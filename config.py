import os

BASE_DIR = os.path.abspath(os.path.dirname(__file__))

SECRET_KEY = "your_secret_key_here"

SQLALCHEMY_DATABASE_URI = "mysql+pymysql://root@localhost/cartoon_db"
SQLALCHEMY_TRACK_MODIFICATIONS = False

UPLOAD_FOLDER = os.path.join(BASE_DIR, "static/uploads")
OUTPUT_FOLDER = os.path.join(BASE_DIR, "static/outputs")

if not os.path.exists(UPLOAD_FOLDER):
    os.makedirs(UPLOAD_FOLDER)

if not os.path.exists(OUTPUT_FOLDER):
    os.makedirs(OUTPUT_FOLDER)
