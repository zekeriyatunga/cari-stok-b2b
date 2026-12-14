import os
import secrets

import psycopg2
from flask import Flask, render_template

from app.db import baglantiyi_kapat
from app.routes.giris import giris_bp


def create_app():
    app = Flask(__name__)
    # SECRET_KEY oturum çerezini imzalar. .env'de yoksa rastgele üretilir; uygulama yeniden başlayınca oturumlar düşer.
    app.config["SECRET_KEY"] = os.getenv("SECRET_KEY") or secrets.token_hex(32)
    app.config["SESSION_COOKIE_HTTPONLY"] = True
    app.config["SESSION_COOKIE_SAMESITE"] = "Lax"

    app.register_blueprint(giris_bp)
    app.teardown_appcontext(baglantiyi_kapat)

    # Türkçe Windows'ta bağlantı hatası UnicodeDecodeError olarak da gelebilir (README 1.6)
    @app.errorhandler(UnicodeDecodeError)
    @app.errorhandler(psycopg2.OperationalError)
    def veritabani_hatasi(hata):
        app.logger.error("Veritabanı hatası: %s", hata)
        return render_template("hata.html", mesaj="Veritabanına ulaşılamıyor. Lütfen daha sonra tekrar deneyin."), 503

    return app
