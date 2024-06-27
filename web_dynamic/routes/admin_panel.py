from flask import Blueprint, render_template, session, redirect, url_for
import mysql.connector

from web_dynamic.app import get_cart_count
from web_dynamic.config import db_config
bp = Blueprint('admin_panel', __name__)

@bp.route('/admin', methods=['GET'])
def admin_panel():
    if 'email' in session and session['email'] == 'admin@frb.com':
        cnx = mysql.connector.connect(**db_config)
        cursor = cnx.cursor(dictionary=True)

        # Query for users
        cursor.execute("SELECT * FROM User")
        users = cursor.fetchall()

        # Query for orders
        cursor.execute("SELECT * FROM Order")
        orders = cursor.fetchall()

        # Query for products
        cursor.execute("SELECT * FROM Product")
        products = cursor.fetchall()

        # Query for shippings
        cursor.execute("SELECT * FROM Shipping")
        shippings = cursor.fetchall()

        cursor.close()
        cnx.close()

        return render_template('admin_panel.html', users=users, orders=orders, products=products, shippings=shippings)
    else:
        return redirect(url_for('signin'))

if __name__ == '__main__':
    app.register_blueprint(bp)
    app.run(debug=True)