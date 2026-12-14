import os

import psycopg2
from dotenv import load_dotenv
from flask import g, session

load_dotenv()


def get_connection():
    return psycopg2.connect(
        host=os.getenv("DB_HOST", "localhost"),
        port=os.getenv("DB_PORT", "5432"),
        dbname=os.getenv("DB_NAME", "cari_stok"),
        user=os.getenv("DB_USER", "postgres"),
        password=os.getenv("DB_PASSWORD")
    )


def istek_baglantisi():
    """Bu isteğin veritabanı bağlantısını döndürür; ilk çağrıda açar, istek bitince kapanır.

    Giriş yapmış kullanıcının kimliği veritabanına oturum değişkeni olarak bildirilir:
    app.isletme_id satır düzeyi güvenlikte (RLS), app.kullanici_id günlük kayıtlarında kullanılır.
    """
    if "baglanti" not in g:
        g.baglanti = get_connection()
        if "kullanici_id" in session:
            with g.baglanti.cursor() as cur:
                cur.execute(
                    "SELECT set_config('app.isletme_id', %s, false), set_config('app.kullanici_id', %s, false)",
                    (str(session["isletme_id"]), str(session["kullanici_id"])),
                )
            # commit edilmezse sonraki bir rollback bu ayarları da geri alır
            g.baglanti.commit()
    return g.baglanti


def baglantiyi_kapat(hata=None):
    baglanti = g.pop("baglanti", None)
    if baglanti is not None:
        baglanti.close()
