-- Modül M7 Örnek Verileri: Teklif ve Sözleşme
-- Sahibi: Zekeriya
-- Ön koşul: db/kur.sql, M01_referans_veri.sql, M02_isletme_veri.sql, M03_rbac_veri.sql yüklenmiş ve
--           Yoldaş'ın ürün tabloları (Birimler, Urunler, Urun_Varyantlari) dolu olmalıdır.
-- Not: Kimlik (PK) sütunlarına değer verilmez. Başka tablolara bağlanan değerler alt sorguyla alınır,
--      böylece sabit ID'lere bağımlı kalmaz. Alıcı = Marmara Sağlık, satıcı = Anadolu Tedarik (M05, M09 ve M12 ile aynı yön).
-- Not: genel_toplam KDV dahildir ve kalemlerle uyumludur. trg_belge_toplam kuruluysa kalemler eklenince aynı değeri hesaplar.

-- 1. Teklif_Talepleri (48) — 2 talep: biri davetli, biri doğrudan
INSERT INTO Teklif_Talepleri (alici_isletme_id, olusturan_id, rfq_no, baslik, usul, son_teklif_tarihi, durum) VALUES
(
    (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '9876543210'),
    (SELECT kullanici_id FROM Kullanicilar WHERE kullanici_adi = 'marmara.satinalma'),
    'RFQ-2027-0001', 'Ocak ayı sarf malzeme talebi', 'DAVETLI', '2027-01-10 17:00:00+03', 'ACIK'
),
(
    (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '9876543210'),
    (SELECT kullanici_id FROM Kullanicilar WHERE kullanici_adi = 'marmara.satinalma'),
    'RFQ-2027-0002', 'Tek tedarikçiden acil alım talebi', 'DOGRUDAN', '2027-01-12 12:00:00+03', 'KAPANDI'
);

-- 2. Teklif_Talep_Kalemleri (49) — 1. talepte 2 kalem, 2. talepte 1 kalem
INSERT INTO Teklif_Talep_Kalemleri (rfq_id, urun_id, birim_id, miktar, hedef_birim_fiyat, teknik_sartname) VALUES
(
    (SELECT rfq_id FROM Teklif_Talepleri WHERE rfq_no = 'RFQ-2027-0001'),
    (SELECT urun_id FROM Urunler ORDER BY urun_id LIMIT 1),
    (SELECT birim_id FROM Birimler ORDER BY birim_id LIMIT 1),
    500.000, 12.50, 'Steril, tek kullanımlık'
),
(
    (SELECT rfq_id FROM Teklif_Talepleri WHERE rfq_no = 'RFQ-2027-0001'),
    (SELECT urun_id FROM Urunler ORDER BY urun_id OFFSET 1 LIMIT 1),
    (SELECT birim_id FROM Birimler ORDER BY birim_id LIMIT 1),
    200.000, NULL, NULL
),
(
    (SELECT rfq_id FROM Teklif_Talepleri WHERE rfq_no = 'RFQ-2027-0002'),
    (SELECT urun_id FROM Urunler ORDER BY urun_id LIMIT 1),
    (SELECT birim_id FROM Birimler ORDER BY birim_id LIMIT 1),
    50.000, 11.00, NULL
);

-- 3. Teklif_Talep_Davetleri (50) — 1. talebe satıcı davet edilir
INSERT INTO Teklif_Talep_Davetleri (rfq_id, satici_isletme_id) VALUES
(
    (SELECT rfq_id FROM Teklif_Talepleri WHERE rfq_no = 'RFQ-2027-0001'),
    (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '1234567890')
);

-- 4. Teklifler (51) — TKL-0001 iki revizyonlu, TKL-0002 talepten bağımsız taslak
INSERT INTO Teklifler (rfq_id, alici_isletme_id, satici_isletme_id, para_birimi_id, teklif_no, revizyon_no,
                       kur_degeri, gecerlilik_bitis, odeme_vadesi_gun, genel_toplam, durum) VALUES
(
    (SELECT rfq_id FROM Teklif_Talepleri WHERE rfq_no = 'RFQ-2027-0001'),
    (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '9876543210'),
    (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '1234567890'),
    (SELECT para_birimi_id FROM Para_Birimleri ORDER BY para_birimi_id LIMIT 1),
    'TKL-2027-0001', 1, 1, '2027-02-10', 30, 7500.00, 'GONDERILDI'
),
(
    (SELECT rfq_id FROM Teklif_Talepleri WHERE rfq_no = 'RFQ-2027-0001'),
    (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '9876543210'),
    (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '1234567890'),
    (SELECT para_birimi_id FROM Para_Birimleri ORDER BY para_birimi_id LIMIT 1),
    'TKL-2027-0001', 2, 1, '2027-02-10', 45, 7800.00, 'KABUL'
),
(
    NULL,
    (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '9876543210'),
    (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '1234567890'),
    (SELECT para_birimi_id FROM Para_Birimleri ORDER BY para_birimi_id LIMIT 1),
    'TKL-2027-0002', 1, 1, '2027-03-01', 0, 0.00, 'TASLAK'
);

-- 5. Teklif_Detaylari (52) — 2. revizyona 2 kalem, 1. revizyona 1 kalem
INSERT INTO Teklif_Detaylari (teklif_id, rfq_kalem_id, varyant_id, birim_id, miktar, birim_fiyat,
                              iskonto_orani, kdv_orani, teslim_suresi_gun) VALUES
(
    (SELECT teklif_id FROM Teklifler WHERE teklif_no = 'TKL-2027-0001' AND revizyon_no = 2),
    (SELECT rfq_kalem_id FROM Teklif_Talep_Kalemleri ORDER BY rfq_kalem_id LIMIT 1),
    (SELECT varyant_id FROM Urun_Varyantlari ORDER BY varyant_id LIMIT 1),
    (SELECT birim_id FROM Birimler ORDER BY birim_id LIMIT 1),
    500.000, 12.00, 5.00, 20.00, 7
),
(
    (SELECT teklif_id FROM Teklifler WHERE teklif_no = 'TKL-2027-0001' AND revizyon_no = 2),
    NULL,
    (SELECT varyant_id FROM Urun_Varyantlari ORDER BY varyant_id LIMIT 1),
    (SELECT birim_id FROM Birimler ORDER BY birim_id LIMIT 1),
    100.000, 8.00, 0, 20.00, NULL
),
(
    (SELECT teklif_id FROM Teklifler WHERE teklif_no = 'TKL-2027-0001' AND revizyon_no = 1),
    (SELECT rfq_kalem_id FROM Teklif_Talep_Kalemleri ORDER BY rfq_kalem_id LIMIT 1),
    (SELECT varyant_id FROM Urun_Varyantlari ORDER BY varyant_id LIMIT 1),
    (SELECT birim_id FROM Birimler ORDER BY birim_id LIMIT 1),
    500.000, 12.50, 0, 20.00, 10
);

-- 6. Cerceve_Sozlesmeler (53) — 1 aktif yıllık, 1 taslak bayilik
INSERT INTO Cerceve_Sozlesmeler (satici_isletme_id, alici_isletme_id, para_birimi_id, sozlesme_no, tip,
                                 baslangic, bitis, odeme_vadesi_gun, durum) VALUES
(
    (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '1234567890'),
    (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '9876543210'),
    (SELECT para_birimi_id FROM Para_Birimleri ORDER BY para_birimi_id LIMIT 1),
    'SZL-2027-0001', 'YILLIK', '2027-01-01', '2027-12-31', 30, 'AKTIF'
),
(
    (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '1234567890'),
    (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '9876543210'),
    (SELECT para_birimi_id FROM Para_Birimleri ORDER BY para_birimi_id LIMIT 1),
    'SZL-2027-0002', 'BAYILIK', '2027-02-01', '2028-01-31', 60, 'TASLAK'
);

-- 7. Sozlesme_Kalemleri (54) — 1. sözleşmeye 1 kalem
INSERT INTO Sozlesme_Kalemleri (sozlesme_id, varyant_id, birim_id, taahhut_miktar, sabit_birim_fiyat) VALUES
(
    (SELECT sozlesme_id FROM Cerceve_Sozlesmeler WHERE sozlesme_no = 'SZL-2027-0001'),
    (SELECT varyant_id FROM Urun_Varyantlari ORDER BY varyant_id LIMIT 1),
    (SELECT birim_id FROM Birimler ORDER BY birim_id LIMIT 1),
    10000.000, 11.50
);
