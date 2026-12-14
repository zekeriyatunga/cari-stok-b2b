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

-- 4. Kategoriler (20) — 2 kök kategori, sonra 3 alt kategori (alt kategoriler kökleri alt sorguyla bulur)
INSERT INTO Kategoriler (ust_kategori_id, sektor_id, kod, ad, lot_zorunlu_mu, seri_zorunlu_mu, skt_zorunlu_mu) VALUES
    (NULL, (SELECT sektor_id FROM Sektorler WHERE kod = 'MEDIKAL'), 'MEDIKAL', 'Medikal Ürünler', FALSE, FALSE, FALSE),
    (NULL, (SELECT sektor_id FROM Sektorler WHERE kod = 'GIDA'), 'GIDA', 'Gıda Ürünleri', FALSE, FALSE, FALSE);

INSERT INTO Kategoriler (ust_kategori_id, sektor_id, kod, ad, lot_zorunlu_mu, seri_zorunlu_mu, skt_zorunlu_mu) VALUES
    ((SELECT kategori_id FROM Kategoriler WHERE kod = 'MEDIKAL'), (SELECT sektor_id FROM Sektorler WHERE kod = 'MEDIKAL'), 'MED-SARF', 'Tek Kullanımlık Sarf Malzemeleri', TRUE, FALSE, TRUE),
    ((SELECT kategori_id FROM Kategoriler WHERE kod = 'MEDIKAL'), (SELECT sektor_id FROM Sektorler WHERE kod = 'MEDIKAL'), 'MED-CIHAZ', 'Medikal Cihazlar', FALSE, TRUE, FALSE),
    ((SELECT kategori_id FROM Kategoriler WHERE kod = 'GIDA'), (SELECT sektor_id FROM Sektorler WHERE kod = 'GIDA'), 'GIDA-ICECEK', 'İçecekler', TRUE, FALSE, TRUE);

-- 5. Markalar (21) — 3 marka
INSERT INTO Markalar (kod, ad, mensei_ulke_id) VALUES
    ('BEYBI', 'Beybi', (SELECT ulke_id FROM Ulkeler WHERE iso_kodu = 'TR')),
    ('HARTMANN', 'Hartmann', (SELECT ulke_id FROM Ulkeler WHERE iso_kodu = 'DE')),
    ('3M', '3M', (SELECT ulke_id FROM Ulkeler WHERE iso_kodu = 'US'));
