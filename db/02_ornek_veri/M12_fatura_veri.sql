-- Modül M12 (Fatura ve İade, Tablo 79 ve 81) Örnek Verileri
-- Sahibi: Emin
-- Ön koşul: db/kur.sql, M01_referans_veri.sql, M02_isletme_veri.sql yüklü olmalı
-- Not: 2 fatura (TASLAK ve ONAYLANDI) ve 5 iade nedeni eklenir.

INSERT INTO Iade_Nedenleri (kod, ad, kusurlu_mal_mi) VALUES
    ('HASARLI_URUN', 'Hasarlı veya Kırık Ürün', TRUE),
    ('YANLIS_SEVK', 'Yanlış Ürün Sevkiyatı', FALSE),
    ('SKT_YAKIN', 'Son Kullanma Tarihi Geçmiş veya Yakın', TRUE),
    ('KALITE_REDDI', 'Giriş Kalite Kontrol Reddi', TRUE),
    ('MUSTERI_VAZGECTI', 'Müşteri Talebiyle İptal / Vazgeçme', FALSE);

INSERT INTO Faturalar (
    fatura_no, ettn, fatura_tipi, senaryo,
    duzenleyen_isletme_id, alici_isletme_id, fatura_adres_id,
    para_birimi_id, kur_degeri, kesim_tarihi, vade_tarihi, durum
) VALUES
    (
        'FTR2026000001',
        '550e8400-e29b-41d4-a716-446655440001',
        'SATIS',
        'TICARI',
        1,
        2,
        (SELECT adres_id FROM Adresler WHERE isletme_id = 2 LIMIT 1),
        (SELECT para_birimi_id FROM Para_Birimleri WHERE kod_iso = 'TRY'),
        1.0000,
        '2026-12-10',
        '2027-01-10',
        'ONAYLANDI'
    ),
    (
        'FTR2026000002',
        NULL,
        'SATIS',
        'TEMEL',
        1,
        2,
        (SELECT adres_id FROM Adresler WHERE isletme_id = 2 LIMIT 1),
        (SELECT para_birimi_id FROM Para_Birimleri WHERE kod_iso = 'TRY'),
        1.0000,
        '2026-12-14',
        '2027-01-14',
        'TASLAK'
    );