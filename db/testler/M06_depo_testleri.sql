-- Modül M6 Kısıt Doğrulama Denemeleri (Hatalı INSERT Senaryoları)
-- Sahibi: Bugra
-- Ön koşul: db/kur.sql ve db/02_ornek_veri/M06_depo_veri.sql yüklenmiş olmalıdır.
-- Not: Her hatalı INSERT tek tek çalıştırılmış, alınan PostgreSQL hata mesajı ve ilgili kısıt altına yorum olarak eklenmiştir.

-- Deneme 1: Hareket_Tipleri için geçersiz yon değeri (0) ekleme
-- INSERT INTO Hareket_Tipleri (kod, ad, yon) VALUES ('GECERSIZ_YON', 'Geçersiz Yön Denemesi', 0);
-- Hata Mesajı: ERROR: new row for relation "hareket_tipleri" violates check constraint "chk_hareket_tipleri_yon"
-- Detay: Failing row contains (11, GECERSIZ_YON, Geçersiz Yön Denemesi, 0).
-- Tetiklenen Kısıt: chk_hareket_tipleri_yon (CHECK yon IN (-1, 1) kısıtı)

-- Deneme 2: Hareket_Tipleri için aynı kod değerini ikinci kez ekleme
-- INSERT INTO Hareket_Tipleri (kod, ad, yon) VALUES ('ALIS_GIRIS', 'Mükerrer Hareket Tipi', 1);
-- Hata Mesajı: ERROR: duplicate key value violates unique constraint "hareket_tipleri_kod_key"
-- Detay: Key (kod)=(ALIS_GIRIS) already exists.
-- Tetiklenen Kısıt: hareket_tipleri_kod_key (UNIQUE kısıtı)
