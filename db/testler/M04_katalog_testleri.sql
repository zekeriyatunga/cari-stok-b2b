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

-- Deneme 4 (Yo-02): Kendi kendisinin üst kategorisi olan kategori ekleme (kimlik elle verildi)
-- INSERT INTO Kategoriler (kategori_id, ust_kategori_id, kod, ad) VALUES (999, 999, 'DONGU-1', 'Kendi Kendisinin Üstü');
-- Hata Mesajı: ERROR: new row for relation "kategoriler" violates check constraint "chk_kategoriler_kendi_ustu"
-- Detay: Failing row contains (999, 999, null, DONGU-1, Kendi Kendisinin Üstü, f, f, f).
-- Tetiklenen Kısıt: chk_kategoriler_kendi_ustu (CHECK ust_kategori_id <> kategori_id kısıtı)

-- Deneme 5 (Yo-02): Aynı kod değeriyle (MEDIKAL) ikinci bir kategori ekleme
-- INSERT INTO Kategoriler (ust_kategori_id, sektor_id, kod, ad) VALUES (NULL, NULL, 'MEDIKAL', 'Aynı Kodlu İkinci Kategori');
-- Hata Mesajı: ERROR: duplicate key value violates unique constraint "kategoriler_kod_key"
-- Detay: Key (kod)=(MEDIKAL) already exists.
-- Tetiklenen Kısıt: kategoriler_kod_key (UNIQUE kısıtı)

-- Deneme 6 (Yo-02): Markalar için var olmayan mensei_ulke_id ile kayıt ekleme
-- INSERT INTO Markalar (kod, ad, mensei_ulke_id) VALUES ('HATA-MARKA', 'Olmayan Ülkeli Marka', 999);
-- Hata Mesajı: ERROR: insert or update on table "markalar" violates foreign key constraint "markalar_mensei_ulke_id_fkey"
-- Detay: Key (mensei_ulke_id)=(999) is not present in table "ulkeler".
-- Tetiklenen Kısıt: markalar_mensei_ulke_id_fkey (FOREIGN KEY kısıtı)

