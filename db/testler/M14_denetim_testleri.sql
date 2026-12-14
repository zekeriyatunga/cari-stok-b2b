-- Modül M14 Kısıt Doğrulama Denemeleri (Hatalı INSERT Senaryoları)
-- Sahibi: Bugra
-- Ön koşul: db/kur.sql, M01_referans_veri.sql, M02_isletme_veri.sql, M03_rbac_veri.sql ve M14_denetim_veri.sql yüklenmiş olmalıdır.
-- Not: Her hatalı INSERT tek tek çalıştırılmış, alınan PostgreSQL hata mesajı ve ilgili kısıt altına yorum olarak eklenmiştir.

-- Deneme 1 (Bu-08): Sistem_Loglari için geçersiz islem değeri ekleme
-- INSERT INTO Sistem_Loglari (kullanici_id, tablo_adi, kayit_id, islem) VALUES (1, 'Isletmeler', 1, 'SELECT');
-- Hata Mesajı: ERROR: new row for relation "sistem_loglari" violates check constraint "chk_sistem_loglari_islem"
-- Detay: Failing row contains (4, 1, Isletmeler, 1, SELECT, null, null, ...).
-- Tetiklenen Kısıt: chk_sistem_loglari_islem (CHECK islem IN ('INSERT', 'UPDATE', 'DELETE') kısıtı)

-- Deneme 2 (Bu-08): Bildirimler için geçersiz tip değeri ekleme
-- INSERT INTO Bildirimler (hedef_isletme_id, tip, mesaj) VALUES (1, 'BILINMEYEN', 'Geçersiz tip denemesi');
-- Hata Mesajı: ERROR: new row for relation "bildirimler" violates check constraint "chk_bildirimler_tip"
-- Detay: Failing row contains (4, 1, null, BILINMEYEN, NORMAL, Geçersiz tip denemesi, null, null, f, ...).
-- Tetiklenen Kısıt: chk_bildirimler_tip (CHECK tip IN (...) kısıtı)

-- Deneme 3 (Bu-08): Bildirimler için geçersiz oncelik değeri ekleme
-- INSERT INTO Bildirimler (hedef_isletme_id, tip, oncelik, mesaj) VALUES (1, 'SKT', 'ACIL', 'Geçersiz öncelik denemesi');
-- Hata Mesajı: ERROR: new row for relation "bildirimler" violates check constraint "chk_bildirimler_oncelik"
-- Detay: Failing row contains (5, 1, null, SKT, ACIL, Geçersiz öncelik denemesi, null, null, f, ...).
-- Tetiklenen Kısıt: chk_bildirimler_oncelik (CHECK oncelik IN ('DUSUK', 'NORMAL', 'YUKSEK') kısıtı)

-- Deneme 4 (Bu-08): Bildirimler için var olmayan hedef_isletme_id ekleme
-- INSERT INTO Bildirimler (hedef_isletme_id, tip, mesaj) VALUES (99999, 'SKT', 'Olmayan işletme bildirimi');
-- Hata Mesajı: ERROR: insert or update on table "bildirimler" violates foreign key constraint "bildirimler_hedef_isletme_id_fkey"
-- Detay: Key (hedef_isletme_id)=(99999) is not present in table "isletmeler".
-- Tetiklenen Kısıt: bildirimler_hedef_isletme_id_fkey (FOREIGN KEY kısıtı)
