import os
import io
import uuid
import cv2
import numpy as np
from PIL import Image
from flask import Flask, render_template, request, flash, redirect, session, url_for
from flask_bcrypt import Bcrypt
from flask_migrate import Migrate
from werkzeug.utils import secure_filename
from flask_mail import Mail, Message

from models import db, User, Images
from config import UPLOAD_FOLDER, OUTPUT_FOLDER, SECRET_KEY

# White-Box Cartoonizer
import sys
sys.path.insert(0, os.path.abspath("./white_box_cartoonizer"))
from cartoonize import WB_Cartoonize

# ---------------- FLASK CONFIG -----------------
app = Flask(__name__)
app.secret_key = SECRET_KEY
app.config['SQLALCHEMY_DATABASE_URI'] = 'mysql+pymysql://root:@localhost/cartoon'
app.config['SQLALCHEMY_TRACK_MODIFICATIONS'] = False

# Ensure folders exist
os.makedirs(UPLOAD_FOLDER, exist_ok=True)
os.makedirs(OUTPUT_FOLDER, exist_ok=True)

migrate = Migrate(app, db)
db.init_app(app)

# ---------------- INIT WHITE-BOX CARTOONIZER -----------------
wb_cartoonizer = WB_Cartoonize(os.path.abspath("white_box_cartoonizer/saved_models/"), gpu=True)

# ---------------- FLASK MAIL CONFIG -----------------
app.config['MAIL_SERVER'] = 'smtp.gmail.com'       # Replace with your SMTP server if not Gmail
app.config['MAIL_PORT'] = 587
app.config['MAIL_USE_TLS'] = True
app.config['MAIL_USE_SSL'] = False
app.config['MAIL_USERNAME'] = 'your_email@gmail.com'       # Replace with your email
app.config['MAIL_PASSWORD'] = 'your_app_password_here'     # Use App Password if Gmail
mail = Mail(app)

# ---------------- HELPER FUNCTIONS -----------------
def login_required(f):
    from functools import wraps
    @wraps(f)
    def decorated_function(*args, **kwargs):
        if 'user_id' not in session:
            flash("Please log in first.")
            return redirect("/login")
        return f(*args, **kwargs)
    return decorated_function

def force_rgb(path):
    try:
        img = Image.open(path)
        if img.mode != "RGB":
            img = img.convert("RGB")
            img.save(path, quality=95)
        return True
    except:
        return False

def cartoonize_image(input_path, output_path):
    img = cv2.imread(input_path)
    if img is None:
        return False
    cartoon = wb_cartoonizer.infer(img)
    cartoon_rgb = cv2.cvtColor(cartoon, cv2.COLOR_BGR2RGB)
    pil_img = Image.fromarray(cartoon_rgb)
    pil_img.save(output_path, quality=95)
    return True

# ---------------- HD IMAGE DOWNLOADER -----------------
import requests
from bs4 import BeautifulSoup
import json

def download_hd_image(query, save_path):
    headers = {
        "User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 "
                      "(KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"
    }
    search_url = f"https://www.bing.com/images/search?q={query}+face&form=HDRSC2"
    response = requests.get(search_url, headers=headers)
    soup = BeautifulSoup(response.text, "html.parser")
    images = soup.find_all("a", class_="iusc")
    if not images:
        return None
    for tag in images:
        try:
            meta_data = json.loads(tag.get("m"))
            hd_url = meta_data.get("murl")
            if hd_url:
                img_data = requests.get(hd_url, headers=headers).content
                with open(save_path, "wb") as f:
                    f.write(img_data)
                force_rgb(save_path)
                return save_path
        except:
            pass
    return None

# ---------------- ROUTES -----------------
@app.route('/')
def home():
    return render_template("base.html")

@app.route('/register', methods=['GET', 'POST'])
def register():
    if request.method == 'POST':
        username = request.form["username"]
        password = request.form["password"]  # Store as plain text (or hash if preferred)
        new_user = User(username=username, password=password)
        db.session.add(new_user)
        db.session.commit()
        flash("Registration successful. Please log in.")
        return redirect("/login")
    return render_template("register.html")

@app.route('/login', methods=['GET', 'POST'])

def login():
    if request.method == 'POST':
        username = request.form["username"]
        password = request.form["password"]
        user = User.query.filter_by(username=username).first()
        if user and user.password == password:
            session['user_id'] = user.id
            session['username'] = user.username
            flash("Logged in successfully!")
            return redirect("/dashboard")
        flash("Invalid username or password")
    return render_template("login.html")

@app.route('/logout')
def logout():
    session.clear()
    flash("You have been logged out.")
    return redirect("/")

@app.route('/dashboard')
@login_required
def dashboard():
    return render_template("dashboard.html")

@app.route('/upload', methods=['GET', 'POST'])
@login_required
def upload():
    if request.method == 'POST':
        image = request.files['image']
        filename = f"{uuid.uuid4().hex}_{secure_filename(image.filename)}"
        input_path = os.path.join(UPLOAD_FOLDER, filename)
        image.save(input_path)
        force_rgb(input_path)

        output_filename = f"cartoon_{filename}"
        output_path = os.path.join(OUTPUT_FOLDER, output_filename)
        cartoonize_image(input_path, output_path)

        new_img = Images(
            user_id=session['user_id'],
            original=filename,
            cartoon=output_filename
        )
        db.session.add(new_img)
        db.session.commit()

        return render_template(
            "cartoonize_result.html",
            original=filename,
            cartoon=output_filename
        )
    return render_template("upload.html")

@app.route('/celebrity', methods=['GET', 'POST'])
@login_required
def celebrity():
    if request.method == 'POST':
        name = request.form['name']
        input_filename = f"{uuid.uuid4().hex}_{name}.jpg"
        input_path = os.path.join(UPLOAD_FOLDER, input_filename)

        result = download_hd_image(name, input_path)
        if not result:
            flash("HD image not found.")
            return render_template("celebrity.html")

        output_filename = f"cartoon_{input_filename}"
        output_path = os.path.join(OUTPUT_FOLDER, output_filename)
        cartoonize_image(input_path, output_path)

        new_img = Images(
            user_id=session['user_id'],
            original=input_filename,
            cartoon=output_filename
        )
        db.session.add(new_img)
        db.session.commit()

        return render_template(
            "cartoonize_result.html",
            original=input_filename,
            cartoon=output_filename
        )
    return render_template("celebrity.html")

@app.route('/gallery')
@login_required
def gallery():
    images = Images.query.filter_by(user_id=session['user_id']).all()
    return render_template("gallery.html", images=images)

# ---------------- SEND EMAIL ROUTE -----------------
@app.route('/send_email', methods=['POST'])
@login_required
def send_email():
    recipient = request.form.get('recipient_email')
    image_file = request.form.get('image_url')  # relative path like 'outputs/cartoon_xyz.jpg'

    if not recipient or not image_file:
        flash("Recipient email or image not specified.")
        return redirect(request.referrer)

    # Full path of the image
    img_path = os.path.join(os.getcwd(), 'static', image_file.split('static/')[-1])

    # Compose email
    msg = Message(
        "Here's your Cartoon Image! 🎨",
        sender=app.config['MAIL_USERNAME'],
        recipients=[recipient]
    )
    msg.body = "Hello! Here is the cartoon image you requested from Cartoonizer Pro."

    # Attach the image
    try:
        with app.open_resource(img_path) as fp:
            msg.attach(os.path.basename(img_path), "image/png", fp.read())
        mail.send(msg)
        flash(f"Image sent successfully to {recipient}!")
    except Exception as e:
        flash(f"Failed to send email: {str(e)}")

    return redirect(request.referrer)

@app.route('/delete_image/<int:image_id>', methods=['POST'])
@login_required
def delete_image(image_id):
    img = Images.query.filter_by(id=image_id, user_id=session['user_id']).first()
    if img:
        # Delete files from static folder
        try:
            os.remove(os.path.join(UPLOAD_FOLDER, img.original))
            os.remove(os.path.join(OUTPUT_FOLDER, img.cartoon))
        except:
            pass
        # Delete from DB
        db.session.delete(img)
        db.session.commit()
        flash("Image deleted successfully!")
    else:
        flash("Image not found or permission denied.")
    return redirect(url_for('gallery'))


# ---------------- RUN APP -----------------
if __name__ == "__main__":
    with app.app_context():
        db.create_all()
    app.run(debug=True)
