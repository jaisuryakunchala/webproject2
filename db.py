# db.py

from flask_mysqldb import MySQL
import MySQLdb.cursors  # ✅ Add this import


mysql = MySQL()  # ← This is what you're importing in app.py
