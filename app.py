# app.py

from flask import Flask, render_template
from db import mysql
import config

# Import blueprints
from routes.startup import startups_bp
from routes.investor import investor_bp

app = Flask(__name__)
app.secret_key = 'supersecretkey123'


# MySQL Config
app.config['MYSQL_HOST'] = config.MYSQL_HOST
app.config['MYSQL_USER'] = config.MYSQL_USER
app.config['MYSQL_PASSWORD'] = config.MYSQL_PASSWORD
app.config['MYSQL_DB'] = config.MYSQL_DB
app.config['MYSQL_PORT'] =  config.MYSQL_PORT

# Initialize MySQL
mysql.init_app(app)

# Register blueprints
app.register_blueprint(startups_bp, url_prefix='/startups')
app.register_blueprint(investor_bp, url_prefix='/investors')


@app.route('/')
def home():
    return render_template('home.html')

if __name__ == '__main__':
    app.run(debug=True)
