-- Modül M2 Kısıt Doğrulama Denemeleri (Hatalı INSERT Senaryoları)
-- Sahibi: Zekeriya
-- Not: Her satır tek tek çalıştırıldığında altında belirtilen kısıt hatasını vermelidir.

-- Deneme 1: vergi_no 10-11 hane rakam değilse (harf içeriyor veya kısa) -> chk_isletmeler_vergi_no CHECK hatası
-- INSERT INTO Isletmeler (vergi_no, vergi_dairesi_id, unvan) VALUES ('12345ABC', 1, 'Hatalı Vergi No A.Ş.');
-- Beklenen Hata: ERROR: new row for relation "isletmeler" violates check constraint "chk_isletmeler_vergi_no"

-- Deneme 2: Geçersiz adres_tipi -> chk_adresler_tip CHECK hatası
-- INSERT INTO Adresler (isletme_id, ilce_id, adres_tipi, acik_adres) VALUES (1, 1, 'EV_ADRESI', 'Test Sokak No:1');
-- Beklenen Hata: ERROR: new row for relation "adresler" violates check constraint "chk_adresler_tip"

-- Deneme 3: Başka bir işletmeye ait adresi şubeye bağlama -> fk_isletme_subeleri_adres_isletme BİLEŞİK FK hatası
-- INSERT INTO Isletme_Subeleri (isletme_id, adres_id, sube_kodu, ad, merkez_mi)
-- VALUES (
--     (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '9876543210'),
--     (SELECT adres_id FROM Adresler WHERE baslik = 'Anadolu Tedarik Genel Merkez'),
--     'SUB-HATA', 'Yanlış Firma Adresli Şube', FALSE
-- );
-- Beklenen Hata: ERROR: insert or update on table "isletme_subeleri" violates foreign key constraint "fk_isletme_subeleri_adres_isletme"

-- Deneme 4: Aynı işletmeye ikinci bir merkez şube (merkez_mi = TRUE) ekleme -> uq_isletme_subeleri_tek_merkez KISMİ UNIQUE INDEX hatası
-- INSERT INTO Isletme_Subeleri (isletme_id, adres_id, sube_kodu, ad, merkez_mi)
-- VALUES (
--     (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '1234567890'),
--     (SELECT adres_id FROM Adresler WHERE baslik = 'Anadolu Tedarik Kuzey Lojistik Sahası'),
--     'MRK-02', 'İkinci Merkez Şube Denemesi', TRUE
-- );
-- Beklenen Hata: ERROR: duplicate key value violates unique constraint "uq_isletme_subeleri_tek_merkez"

-- Deneme 5: Aynı işletmeye ikinci bir birincil yetkili (birincil_mi = TRUE) ekleme -> uq_isletme_yetkilileri_tek_birincil KISMİ UNIQUE INDEX hatası
-- INSERT INTO Isletme_Yetkilileri (isletme_id, ad, soyad, telefon, birincil_mi)
-- VALUES (
--     (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '1234567890'),
--     'Ali', 'Veli', '05550000000', TRUE
-- );
-- Beklenen Hata: ERROR: duplicate key value violates unique constraint "uq_isletme_yetkilileri_tek_birincil"
