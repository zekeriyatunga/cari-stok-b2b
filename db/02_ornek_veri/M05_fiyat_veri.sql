-- Modül M5 Örnek Verileri: Fiyat ve Kampanya
-- Sahibi: Yoldas
-- Ön koşul: db/kur.sql, M01_referans_veri.sql, M02_isletme_veri.sql ve M04_katalog_veri.sql yüklenmiş olmalıdır.
-- Not: Kimlik (PK) sütunlarına değer verilmez, otomatik artar. Satıcı Anadolu Tedarik, alıcılar Marmara Sağlık ve Ege Lojistik.

-- 1. Fiyat_Listeleri (33) — 1 bayi listesi (2027 yılı)
INSERT INTO Fiyat_Listeleri (satici_isletme_id, para_birimi_id, kod, ad, baslangic, bitis) VALUES
    ((SELECT isletme_id FROM Isletmeler WHERE vergi_no = '1234567890'), (SELECT para_birimi_id FROM Para_Birimleri WHERE kod_iso = 'TRY'), 'BAYI-2027', 'Bayi Fiyat Listesi 2027', '2027-01-01', '2027-12-31');

-- 2. Fiyat_Listesi_Kalemleri (34) — eldiven S beden için 3 kademe: 1-50, 51-200, 201 ve üstü (son kademede max boş)
INSERT INTO Fiyat_Listesi_Kalemleri (fiyat_listesi_id, varyant_id, birim_id, min_miktar, max_miktar, birim_fiyat) VALUES
    ((SELECT fiyat_listesi_id FROM Fiyat_Listeleri WHERE kod = 'BAYI-2027'), (SELECT varyant_id FROM Urun_Varyantlari WHERE sku = 'ELD-NTR-001-S'), (SELECT birim_id FROM Birimler WHERE kod = 'ADET'), 1, 50, 14.00),
    ((SELECT fiyat_listesi_id FROM Fiyat_Listeleri WHERE kod = 'BAYI-2027'), (SELECT varyant_id FROM Urun_Varyantlari WHERE sku = 'ELD-NTR-001-S'), (SELECT birim_id FROM Birimler WHERE kod = 'ADET'), 51, 200, 13.25),
    ((SELECT fiyat_listesi_id FROM Fiyat_Listeleri WHERE kod = 'BAYI-2027'), (SELECT varyant_id FROM Urun_Varyantlari WHERE sku = 'ELD-NTR-001-S'), (SELECT birim_id FROM Birimler WHERE kod = 'ADET'), 201, NULL, 12.50);

-- 3. Fiyat_Listesi_Musterileri (35) — listeye 2 alıcı atandı
INSERT INTO Fiyat_Listesi_Musterileri (fiyat_listesi_id, alici_isletme_id, oncelik) VALUES
    ((SELECT fiyat_listesi_id FROM Fiyat_Listeleri WHERE kod = 'BAYI-2027'), (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '9876543210'), 1),
    ((SELECT fiyat_listesi_id FROM Fiyat_Listeleri WHERE kod = 'BAYI-2027'), (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '4567890123'), 1);

-- 4. Musteri_Ozel_Fiyatlar (36) — Marmara Sağlık'a eldiven S beden için ilk 6 ay özel fiyat
INSERT INTO Musteri_Ozel_Fiyatlar (satici_isletme_id, alici_isletme_id, varyant_id, birim_id, para_birimi_id, ozel_fiyat, baslangic, bitis) VALUES
    ((SELECT isletme_id FROM Isletmeler WHERE vergi_no = '1234567890'), (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '9876543210'), (SELECT varyant_id FROM Urun_Varyantlari WHERE sku = 'ELD-NTR-001-S'), (SELECT birim_id FROM Birimler WHERE kod = 'ADET'), (SELECT para_birimi_id FROM Para_Birimleri WHERE kod_iso = 'TRY'), 13.00, '2027-01-01', '2027-06-30');

-- 5. Kampanyalar (37) — biri mal fazlası (oran boş), biri sepet iskontosu (oran dolu)
INSERT INTO Kampanyalar (satici_isletme_id, kod, ad, kampanya_tipi, baslangic, bitis, min_sepet_tutari, indirim_orani) VALUES
    ((SELECT isletme_id FROM Isletmeler WHERE vergi_no = '1234567890'), 'MF-ELDIVEN-2027Q1', '10 koli eldivene 1 koli bedelsiz', 'MAL_FAZLASI', '2027-01-01', '2027-03-31', NULL, NULL),
    ((SELECT isletme_id FROM Isletmeler WHERE vergi_no = '1234567890'), 'SEPET-10-2027', '25.000 TL üzeri sepete %10 iskonto', 'SEPET_ISKONTO', '2027-01-01', '2027-12-31', 25000.00, 10.00);

-- 6. Kampanya_Kalemleri (38) — 10 alana 1 bedelsiz
INSERT INTO Kampanya_Kalemleri (kampanya_id, varyant_id, al_miktar, bedelsiz_miktar) VALUES
    ((SELECT kampanya_id FROM Kampanyalar WHERE kod = 'MF-ELDIVEN-2027Q1'), (SELECT varyant_id FROM Urun_Varyantlari WHERE sku = 'ELD-NTR-001-S'), 10, 1);
