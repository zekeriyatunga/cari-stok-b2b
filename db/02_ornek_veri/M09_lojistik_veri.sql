-- Modül M9 Örnek Verileri: Lojistik ve İrsaliye (61-64, 67)
-- Sahibi: Yoldas
-- Ön koşul: db/kur.sql, M01-M04 verileri, M06_depo_veri.sql ve M08_siparis_veri.sql yüklenmiş olmalıdır.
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

-- 6. Irsaliye_Detaylari (65) — sevk irsaliyesinde siparişin 2 kalemi (kaynak Anadolu'nun rafı), iade irsaliyesinde siparişsiz 1 kalem (hedef Anadolu'nun mal kabulü)
INSERT INTO Irsaliye_Detaylari (irsaliye_id, siparis_detay_id, varyant_id, lot_id, birim_id, miktar, kaynak_lokasyon_id, hedef_lokasyon_id, teslim_alinan_miktar) VALUES
    ((SELECT irsaliye_id FROM Irsaliyeler WHERE irsaliye_no = 'IRS-2027-000001'), (SELECT sd.siparis_detay_id FROM Siparis_Detaylari sd JOIN Siparisler s ON s.siparis_id = sd.siparis_id WHERE s.siparis_no = 'SIP-2027-0001' AND NOT sd.mal_fazlasi_mi ORDER BY sd.siparis_detay_id LIMIT 1), (SELECT varyant_id FROM Urun_Varyantlari WHERE sku = 'ELD-NTR-001-S'), (SELECT lot_id FROM Parti_Lotlar WHERE lot_no = 'LOT-2026-001'), (SELECT birim_id FROM Birimler WHERE kod = 'ADET'), 500, (SELECT lokasyon_id FROM Depo_Lokasyonlari WHERE barkod = 'LOC-MRK-A010101'), NULL, 500),
    ((SELECT irsaliye_id FROM Irsaliyeler WHERE irsaliye_no = 'IRS-2027-000001'), (SELECT sd.siparis_detay_id FROM Siparis_Detaylari sd JOIN Siparisler s ON s.siparis_id = sd.siparis_id WHERE s.siparis_no = 'SIP-2027-0001' AND sd.mal_fazlasi_mi ORDER BY sd.siparis_detay_id LIMIT 1), (SELECT varyant_id FROM Urun_Varyantlari WHERE sku = 'ELD-NTR-001-S'), (SELECT lot_id FROM Parti_Lotlar WHERE lot_no = 'LOT-2026-001'), (SELECT birim_id FROM Birimler WHERE kod = 'ADET'), 50, (SELECT lokasyon_id FROM Depo_Lokasyonlari WHERE barkod = 'LOC-MRK-A010101'), NULL, 50),
    ((SELECT irsaliye_id FROM Irsaliyeler WHERE irsaliye_no = 'IRS-2027-000002'), NULL, (SELECT varyant_id FROM Urun_Varyantlari WHERE sku = 'ELD-NTR-001-S'), (SELECT lot_id FROM Parti_Lotlar WHERE lot_no = 'LOT-2026-001'), (SELECT birim_id FROM Birimler WHERE kod = 'ADET'), 20, NULL, (SELECT lokasyon_id FROM Depo_Lokasyonlari WHERE barkod = 'LOC-MRK-GENEL'), NULL);

-- 7. Irsaliye_Seri_Numaralari (66) — seri numaralı ürün sevk kalemiyle çıkıyor
INSERT INTO Irsaliye_Seri_Numaralari (irsaliye_detay_id, seri_id) VALUES
    ((SELECT d.irsaliye_detay_id FROM Irsaliye_Detaylari d JOIN Irsaliyeler i ON i.irsaliye_id = d.irsaliye_id WHERE i.irsaliye_no = 'IRS-2027-000001' AND d.miktar = 500), (SELECT seri_id FROM Seri_Numaralari WHERE seri_no = 'SERI-2026-0001'));

-- 8. Paket_Icerikleri (68) — palette 450 adet, kolide iki kalemden 50 + 50 adet (karışık koli)
INSERT INTO Paket_Icerikleri (paket_id, irsaliye_detay_id, miktar) VALUES
    ((SELECT paket_id FROM Sevkiyat_Paketleri WHERE sscc = '008691234500000011'), (SELECT d.irsaliye_detay_id FROM Irsaliye_Detaylari d JOIN Irsaliyeler i ON i.irsaliye_id = d.irsaliye_id WHERE i.irsaliye_no = 'IRS-2027-000001' AND d.miktar = 500), 450),
    ((SELECT paket_id FROM Sevkiyat_Paketleri WHERE sscc = '008691234500000028'), (SELECT d.irsaliye_detay_id FROM Irsaliye_Detaylari d JOIN Irsaliyeler i ON i.irsaliye_id = d.irsaliye_id WHERE i.irsaliye_no = 'IRS-2027-000001' AND d.miktar = 500), 50),
    ((SELECT paket_id FROM Sevkiyat_Paketleri WHERE sscc = '008691234500000028'), (SELECT d.irsaliye_detay_id FROM Irsaliye_Detaylari d JOIN Irsaliyeler i ON i.irsaliye_id = d.irsaliye_id WHERE i.irsaliye_no = 'IRS-2027-000001' AND d.miktar = 50), 50);
