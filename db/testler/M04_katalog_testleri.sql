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

-- Deneme 7 (Yo-04): Negatif liste fiyatlı varyant ekleme
-- INSERT INTO Urun_Varyantlari (urun_id, para_birimi_id, sku, varyant_adi, liste_fiyati) VALUES ((SELECT urun_id FROM Urunler WHERE urun_kodu = 'ELD-NTR-001'), (SELECT para_birimi_id FROM Para_Birimleri WHERE kod_iso = 'TRY'), 'ELD-NTR-001-HATA', 'Negatif Fiyatlı Varyant', -5.00);
-- Hata Mesajı: ERROR: new row for relation "urun_varyantlari" violates check constraint "chk_urun_varyantlari_fiyat"
-- Detay: Failing row contains (5, 1, null, 1, ELD-NTR-001-HATA, null, Negatif Fiyatlı Varyant, -5.00, t).
-- Tetiklenen Kısıt: chk_urun_varyantlari_fiyat (CHECK liste_fiyati >= 0 kısıtı)

-- Deneme 8 (Yo-04): Aynı sku değerini (ELD-NTR-001-S) ikinci kez ekleme
-- INSERT INTO Urun_Varyantlari (urun_id, para_birimi_id, sku, varyant_adi, liste_fiyati) VALUES ((SELECT urun_id FROM Urunler WHERE urun_kodu = 'ELD-NTR-001'), (SELECT para_birimi_id FROM Para_Birimleri WHERE kod_iso = 'TRY'), 'ELD-NTR-001-S', 'Aynı SKU Denemesi', 14.50);
-- Hata Mesajı: ERROR: duplicate key value violates unique constraint "urun_varyantlari_sku_key"
-- Detay: Key (sku)=(ELD-NTR-001-S) already exists.
-- Tetiklenen Kısıt: urun_varyantlari_sku_key (UNIQUE kısıtı)

-- Deneme 9 (Yo-04): Listede olmayan urun_tipi (HIZMET) ile ürün ekleme
-- INSERT INTO Urunler (tanimlayan_isletme_id, kategori_id, temel_birim_id, kdv_vergi_id, urun_kodu, ad, urun_tipi) VALUES ((SELECT isletme_id FROM Isletmeler WHERE vergi_no = '1234567890'), (SELECT kategori_id FROM Kategoriler WHERE kod = 'MED-SARF'), (SELECT birim_id FROM Birimler WHERE kod = 'ADET'), (SELECT vergi_id FROM Vergi_Tanimlari WHERE kod = 'KDV10'), 'HATA-001', 'Geçersiz Tipli Ürün', 'HIZMET');
-- Hata Mesajı: ERROR: new row for relation "urunler" violates check constraint "chk_urunler_tip"
-- Detay: Failing row contains (4, 1, 3, null, 1, 2, HATA-001, Geçersiz Tipli Ürün, null, HIZMET, t).
-- Tetiklenen Kısıt: chk_urunler_tip (CHECK urun_tipi IN ('TICARI','HAMMADDE','YARI_MAMUL','MAMUL','SET') kısıtı)

-- Deneme 10 (Yo-04): Aynı ürüne aynı varyant_adi (S Beden) ile ikinci varyant ekleme
-- INSERT INTO Urun_Varyantlari (urun_id, para_birimi_id, sku, varyant_adi, liste_fiyati) VALUES ((SELECT urun_id FROM Urunler WHERE urun_kodu = 'ELD-NTR-001'), (SELECT para_birimi_id FROM Para_Birimleri WHERE kod_iso = 'TRY'), 'ELD-NTR-001-S2', 'S Beden', 14.50);
-- Hata Mesajı: ERROR: duplicate key value violates unique constraint "uq_urun_varyantlari_urun_ad"
-- Detay: Key (urun_id, varyant_adi)=(1, S Beden) already exists.
-- Tetiklenen Kısıt: uq_urun_varyantlari_urun_ad (UNIQUE(urun_id, varyant_adi) tablo kısıtı)

