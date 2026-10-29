from app.db import get_connection

def test_db():
    try:
        conn = get_connection()
        cur = conn.cursor()
        cur.execute("SELECT version();")
        db_version = cur.fetchone()
        print("[BAŞARILI] PostgreSQL Baglantisi Saglandi!")
        print(f"Sunucu Surumu: {db_version[0]}")
        cur.close()
        conn.close()
    except Exception as e:
        print("[HATA] Veritabanina baglanilamadi:")
        print(e)

if __name__ == "__main__":
    test_db()