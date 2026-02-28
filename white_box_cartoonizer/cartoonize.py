import os
import uuid
import cv2
import numpy as np

import tensorflow.compat.v1 as tf
tf.disable_eager_execution()

import network
import guided_filter
import tf_slim as slim  # Use tf_slim instead of tf.contrib.slim

class WB_Cartoonize:
    def __init__(self, weights_dir, gpu=True):
        if not os.path.exists(weights_dir):
            raise FileNotFoundError("Weights Directory not found, check path")
        self.load_model(weights_dir, gpu)
        print("Weights successfully loaded")
    
    def resize_crop(self, image):
        h, w, c = np.shape(image)
        if min(h, w) > 720:
            if h > w:
                h, w = int(720*h/w), 720
            else:
                h, w = 720, int(720*w/h)
        image = cv2.resize(image, (w, h), interpolation=cv2.INTER_AREA)
        h, w = (h//8)*8, (w//8)*8
        return image[:h, :w, :]

    def load_model(self, weights_dir, gpu):
        tf.reset_default_graph()
        self.input_photo = tf.placeholder(tf.float32, [1, None, None, 3], name='input_image')
        network_out = network.unet_generator(self.input_photo)
        self.final_out = guided_filter.guided_filter(self.input_photo, network_out, r=1, eps=5e-3)

        all_vars = tf.trainable_variables()
        gene_vars = [var for var in all_vars if 'generator' in var.name]
        saver = tf.train.Saver(var_list=gene_vars)

        config = tf.ConfigProto()
        if gpu:
            config.gpu_options.allow_growth = True
            config.device_count['GPU'] = 1
        else:
            config.device_count['GPU'] = 0

        self.sess = tf.Session(config=config)
        self.sess.run(tf.global_variables_initializer())
        saver.restore(self.sess, tf.train.latest_checkpoint(weights_dir))

    def infer(self, image):
        image = self.resize_crop(image)
        batch_image = image.astype(np.float32)/127.5 - 1
        batch_image = np.expand_dims(batch_image, axis=0)
        output = self.sess.run(self.final_out, feed_dict={self.input_photo: batch_image})
        output = (np.squeeze(output) + 1) * 127.5
        return np.clip(output, 0, 255).astype(np.uint8)
