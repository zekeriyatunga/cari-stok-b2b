-- Modül M13 Örnek Verileri: Ödeme ve Finans (Tablo 84-88)
-- Sahibi: Emin
-- Ön koşul: db/kur.sql, M01_referans_veri.sql, M02_isletme_veri.sql ve M03_rbac_veri.sql yüklenmiş olmalıdır.
-- Not: Kimlik (PK) sütunlarına değer verilmez. Başka tablolara bağlanan değerler alt sorguyla alınır.

-- 1. Odeme_Yontemleri (84) — 7 yöntem
INSERT INTO Odeme_Yontemleri (kod, ad, cek_senet_gerektirir_mi, valor_gun) VALUES
    ('HAVALE_EFT', 'Havale / EFT',        FALSE, 0),
    ('NAKIT',      'Nakit',               FALSE, 0),
    ('KREDI_KARTI','Kredi Kartı',         FALSE, 1),
    ('DBS',        'Doğrudan Borçlandırma Sistemi', FALSE, 0),
    ('CEK',        'Çek',                 TRUE,  0),
    ('SENET',      'Senet',               TRUE,  0),
    ('MAHSUP',     'Mahsup',              FALSE, 0);

-- 2. Banka_Hesaplari (85) — 2 hesap (biri vadesiz, biri DBS)
INSERT INTO Banka_Hesaplari (isletme_id, banka_id, para_birimi_id, iban, hesap_tipi) VALUES
(
    (SELECT isletme_id FROM Isletmeler ORDER BY isletme_id LIMIT 1),
    (SELECT banka_id FROM Bankalar ORDER BY banka_id LIMIT 1),
    (SELECT para_birimi_id FROM Para_Birimleri ORDER BY para_birimi_id LIMIT 1),
    'TR330006100519786457841326', 'VADESIZ'
),
(
    (SELECT isletme_id FROM Isletmeler ORDER BY isletme_id OFFSET 1 LIMIT 1),
    (SELECT banka_id FROM Bankalar ORDER BY banka_id OFFSET 1 LIMIT 1),
    (SELECT para_birimi_id FROM Para_Birimleri ORDER BY para_birimi_id LIMIT 1),
    'TR120006200000112345678901', 'DBS'
);

-- 3. Kasalar (86) — 1 kasa
INSERT INTO Kasalar (sube_id, para_birimi_id, kod, ad, sorumlu_id) VALUES
(
    (SELECT sube_id FROM Isletme_Subeleri ORDER BY sube_id LIMIT 1),
    (SELECT para_birimi_id FROM Para_Birimleri ORDER BY para_birimi_id LIMIT 1),
    'KASA-001', 'Merkez Nakit Kasası',
    (SELECT kullanici_id FROM Kullanicilar ORDER BY kullanici_id LIMIT 1)
);
