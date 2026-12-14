-- Modül M4 Örnek Verileri: Ürün Kataloğu
-- Sahibi: Yoldas
-- Ön koşul: db/kur.sql ve M01_referans_veri.sql yüklenmiş olmalıdır.
-- Not: Kimlik (PK) sütunlarına değer verilmez, otomatik artar. INSERT sırası FK bağımlılık sırasındadır.

-- 1. Birimler (22) — 5 birim (kesirli olanlar kg ve litre)
INSERT INTO Birimler (kod, ad, unece_kodu, kesirli_mi) VALUES
    ('ADET', 'Adet', 'C62', FALSE),
    ('KOLI', 'Koli', 'BX', FALSE),
    ('PALET', 'Palet', 'PF', FALSE),
    ('KG', 'Kilogram', 'KGM', TRUE),
    ('LT', 'Litre', 'LTR', TRUE);

-- 2. Vergi_Tanimlari (23) — 3 KDV tanımı, 1 tevkifat
INSERT INTO Vergi_Tanimlari (vergi_tipi, kod, ad) VALUES
    ('KDV', 'KDV1', 'KDV %1'),
    ('KDV', 'KDV10', 'KDV %10'),
    ('KDV', 'KDV20', 'KDV %20'),
    ('TEVKIFAT', 'TEV_7_10', 'KDV Tevkifatı 7/10');

-- 3. Muadil_Gruplari (27) — 2 grup
INSERT INTO Muadil_Gruplari (kod, iliski_tipi, aciklama) VALUES
    ('MUADIL-NTR-ELD', 'BIREBIR', 'Farklı markaların pudrasız nitril muayene eldivenleri birbirinin yerine kullanılabilir'),
    ('OEM-FILTRE-HAVA', 'OEM', 'Hava filtresi OEM parça ve yan sanayi muadilleri');
