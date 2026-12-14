-- Modül M6 Örnek Verileri: Depo Yapısı ve Envanter
-- Sahibi: Bugra
-- Ön koşul: db/kur.sql, M01_referans_veri.sql ve M02_isletme_veri.sql yüklenmiş olmalıdır.
-- Not: Kimlik (PK) sütunlarına değer verilmez, otomatik artar. INSERT sırası FK bağımlılık sırasındadır.

-- 1. Hareket_Tipleri (43) — Sözlükteki 10 hareket tipi
INSERT INTO Hareket_Tipleri (kod, ad, yon) VALUES
    ('ALIS_GIRIS', 'Alış Mal Kabul Girişi', 1),
    ('SATIS_CIKIS', 'Satış Sevkiyat Çıkışı', -1),
    ('IADE_GIRIS', 'Satış İade Girişi', 1),
    ('IADE_CIKIS', 'Alış İade Çıkışı', -1),
    ('TRANSFER_CIKIS', 'Depolar Arası Transfer Çıkışı', -1),
    ('TRANSFER_GIRIS', 'Depolar Arası Transfer Girişi', 1),
    ('SAYIM_FAZLA', 'Stok Sayım Fazlası Girişi', 1),
    ('SAYIM_EKSIK', 'Stok Sayım Eksiği Çıkışı', -1),
    ('URETIM_SARF', 'Üretim Sarf Çıkışı', -1),
    ('URETIM_GIRIS', 'Üretim Mamul Girişi', 1);

-- 2. Depolar (39) — 2 depo (biri ANA, biri SOGUK)
INSERT INTO Depolar (sube_id, kod, ad, depo_tipi, min_sicaklik_c, max_sicaklik_c) VALUES
(
    (
        SELECT s.sube_id
        FROM Isletme_Subeleri s
        JOIN Isletmeler i ON i.isletme_id = s.isletme_id
        WHERE i.vergi_no = '1234567890' AND s.sube_kodu = 'MRK-01'
    ),
    'DEP-MRK-01',
    'Anadolu Tedarik Merkez Ana Depo',
    'ANA',
    15.00,
    25.00
),
(
    (
        SELECT s.sube_id
        FROM Isletme_Subeleri s
        JOIN Isletmeler i ON i.isletme_id = s.isletme_id
        WHERE i.vergi_no = '1234567890' AND s.sube_kodu = 'SUB-02'
    ),
    'DEP-SOG-01',
    'Anadolu Tedarik Kuzey Soğuk Zincir Deposu',
    'SOGUK',
    2.00,
    8.00
);

-- 3. Depo_Bolgeleri (40) — Her depoya 2 bölge (toplam 4 bölge)
INSERT INTO Depo_Bolgeleri (depo_id, kod, bolge_tipi) VALUES
(
    (SELECT depo_id FROM Depolar WHERE kod = 'DEP-MRK-01'),
    'MK-01',
    'MAL_KABUL'
),
(
    (SELECT depo_id FROM Depolar WHERE kod = 'DEP-MRK-01'),
    'RAF-A',
    'RAF'
),
(
    (SELECT depo_id FROM Depolar WHERE kod = 'DEP-SOG-01'),
    'SOG-01',
    'SOGUK'
),
(
    (SELECT depo_id FROM Depolar WHERE kod = 'DEP-SOG-01'),
    'SEVK-01',
    'SEVK'
);
