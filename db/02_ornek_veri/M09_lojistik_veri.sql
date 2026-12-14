-- Modül M9 Örnek Verileri: Lojistik ve İrsaliye (61-64, 67)
-- Sahibi: Yoldas
-- Ön koşul: db/kur.sql, M01_referans_veri.sql ve M02_isletme_veri.sql yüklenmiş olmalıdır.
-- Not: Kimlik (PK) sütunlarına değer verilmez, otomatik artar. Taşıyıcı Ege Lojistik, gönderen Anadolu Tedarik, alıcı Marmara Sağlık.

-- 1. Araclar (61) — Ege Lojistik'in 2 aracı, Anadolu Tedarik'in 1 özmal panelvanı
INSERT INTO Araclar (sahip_isletme_id, plaka, dorse_plaka, arac_tipi) VALUES
    ((SELECT isletme_id FROM Isletmeler WHERE vergi_no = '4567890123'), '35 EGE 101', '35 DRS 101', 'TIR'),
    ((SELECT isletme_id FROM Isletmeler WHERE vergi_no = '4567890123'), '35 EGE 202', NULL, 'FRIGO'),
    ((SELECT isletme_id FROM Isletmeler WHERE vergi_no = '1234567890'), '34 ANT 303', NULL, 'PANELVAN');

-- 2. Soforler (62) — Ege Lojistik'in 2 şoförü
INSERT INTO Soforler (isletme_id, ad, soyad, tckn, telefon) VALUES
    ((SELECT isletme_id FROM Isletmeler WHERE vergi_no = '4567890123'), 'Hasan', 'Çelik', '10000000146', '05421112233'),
    ((SELECT isletme_id FROM Isletmeler WHERE vergi_no = '4567890123'), 'Murat', 'Koç', '10000000234', '05421112244');

-- 3. Sevkiyatlar (63) — biri teslim edilmiş, biri henüz planlanmış
INSERT INTO Sevkiyatlar (tasiyici_isletme_id, arac_id, sofor_id, takip_no, cikis_tarihi, teslim_tarihi, teslim_alan, navlun_tutari, durum) VALUES
    ((SELECT isletme_id FROM Isletmeler WHERE vergi_no = '4567890123'), (SELECT arac_id FROM Araclar WHERE plaka = '35 EGE 101'), (SELECT sofor_id FROM Soforler WHERE tckn = '10000000146'), 'EGE-2027-000101', '2027-01-20 08:00:00+03', '2027-01-20 14:30:00+03', 'Ayşe Demir', 1850.00, 'TESLIM'),
    ((SELECT isletme_id FROM Isletmeler WHERE vergi_no = '4567890123'), (SELECT arac_id FROM Araclar WHERE plaka = '35 EGE 202'), NULL, NULL, NULL, NULL, NULL, 0, 'PLANLANDI');

-- 4. Irsaliyeler (64) — 1 sevk irsaliyesi (Anadolu → Marmara), 1 iade irsaliyesi (Marmara → Anadolu); teslimat adresi alıcının kendi adresi
INSERT INTO Irsaliyeler (irsaliye_no, ettn, irsaliye_tipi, gonderen_isletme_id, alici_isletme_id, teslimat_adres_id, sevkiyat_id, sevk_tarihi, durum) VALUES
    ('IRS-2027-000001', '7f9c2b1e-5d3a-4e8f-9b21-6c4d2a1e0f11', 'SEVK', (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '1234567890'), (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '9876543210'), (SELECT adres_id FROM Adresler WHERE baslik = 'Marmara Sağlık Ek Hizmet Binası Teslimat Kapısı'), (SELECT sevkiyat_id FROM Sevkiyatlar WHERE takip_no = 'EGE-2027-000101'), '2027-01-20 08:00:00+03', 'ONAYLANDI'),
    ('IRS-2027-000002', NULL, 'IADE', (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '9876543210'), (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '1234567890'), (SELECT adres_id FROM Adresler WHERE baslik = 'Anadolu Tedarik Genel Merkez'), NULL, '2027-02-03 10:00:00+03', 'TASLAK');

-- 5. Sevkiyat_Paketleri (67) — teslim edilen sevkiyatta 1 palet, 1 koli
INSERT INTO Sevkiyat_Paketleri (sevkiyat_id, sscc, kap_tipi, brut_agirlik_kg) VALUES
    ((SELECT sevkiyat_id FROM Sevkiyatlar WHERE takip_no = 'EGE-2027-000101'), '008691234500000011', 'PALET', 412.50),
    ((SELECT sevkiyat_id FROM Sevkiyatlar WHERE takip_no = 'EGE-2027-000101'), '008691234500000028', 'KOLI', 6.80);
