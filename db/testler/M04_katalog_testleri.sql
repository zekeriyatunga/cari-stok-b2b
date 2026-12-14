-- Modül M4 Kısıt Doğrulama Denemeleri (Hatalı INSERT Senaryoları)
-- Sahibi: Yoldas
-- Ön koşul: db/kur.sql, M01_referans_veri.sql ve M04_katalog_veri.sql yüklenmiş olmalıdır.
-- Not: Her hatalı INSERT tek tek çalıştırılmış, alınan PostgreSQL hata mesajı ve ilgili kısıt altına yorum olarak eklenmiştir.

-- Deneme 1 (Yo-01): Vergi_Tanimlari için listede olmayan vergi_tipi (OTV) ekleme
-- INSERT INTO Vergi_Tanimlari (vergi_tipi, kod, ad) VALUES ('OTV', 'OTV_GENEL', 'Özel Tüketim Vergisi');
-- Hata Mesajı: ERROR: new row for relation "vergi_tanimlari" violates check constraint "chk_vergi_tanimlari_tip"
-- Detay: Failing row contains (5, OTV, OTV_GENEL, Özel Tüketim Vergisi).
-- Tetiklenen Kısıt: chk_vergi_tanimlari_tip (CHECK vergi_tipi IN ('KDV','TEVKIFAT') kısıtı)

-- Deneme 2 (Yo-01): Muadil_Gruplari için geçersiz iliski_tipi ekleme
-- INSERT INTO Muadil_Gruplari (kod, iliski_tipi, aciklama) VALUES ('MUADIL-HATA', 'BENZER', 'Geçersiz ilişki tipi denemesi');
-- Hata Mesajı: ERROR: new row for relation "muadil_gruplari" violates check constraint "chk_muadil_gruplari_iliski_tipi"
-- Detay: Failing row contains (3, MUADIL-HATA, BENZER, Geçersiz ilişki tipi denemesi).
-- Tetiklenen Kısıt: chk_muadil_gruplari_iliski_tipi (CHECK iliski_tipi IN ('BIREBIR','ETKEN_ESDEGER','OEM') kısıtı)

-- Deneme 3 (Yo-01): Birimler için aynı kod değerini (ADET) ikinci kez ekleme
-- INSERT INTO Birimler (kod, ad, unece_kodu, kesirli_mi) VALUES ('ADET', 'Adet Tekrar', 'C62', FALSE);
-- Hata Mesajı: ERROR: duplicate key value violates unique constraint "birimler_kod_key"
-- Detay: Key (kod)=(ADET) already exists.
-- Tetiklenen Kısıt: birimler_kod_key (UNIQUE kısıtı)

