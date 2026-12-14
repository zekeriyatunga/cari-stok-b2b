-- Modül M14 Örnek Verileri: Denetim ve Bildirim
-- Sahibi: Bugra
-- Ön koşul: db/kur.sql, M01_referans_veri.sql, M02_isletme_veri.sql ve M03_rbac_veri.sql yüklenmiş olmalıdır.
-- Not: Kimlik (PK) sütunlarına değer verilmez, otomatik artar.

-- 1. Sistem_Loglari (95) — INSERT, UPDATE ve DELETE denetim kayıtları (JSONB)
INSERT INTO Sistem_Loglari (kullanici_id, tablo_adi, kayit_id, islem, eski_veri, yeni_veri) VALUES
(
    (SELECT kullanici_id FROM Kullanicilar WHERE kullanici_adi = 'zekeriya.admin'),
    'Isletmeler',
    1,
    'INSERT',
    NULL,
    '{"vergi_no": "1234567890", "unvan": "Anadolu Medikal ve Endüstriyel Tedarik Ticaret A.Ş.", "aktif_mi": true}'::jsonb
),
(
    (SELECT kullanici_id FROM Kullanicilar WHERE kullanici_adi = 'zekeriya.admin'),
    'Depolar',
    1,
    'UPDATE',
    '{"kod": "DEP-MRK-01", "min_sicaklik_c": 15.00, "max_sicaklik_c": 25.00}'::jsonb,
    '{"kod": "DEP-MRK-01", "min_sicaklik_c": 16.00, "max_sicaklik_c": 24.00}'::jsonb
),
(
    NULL,
    'Musteri_Ozel_Fiyatlar',
    1,
    'DELETE',
    '{"alici_isletme_id": 2, "ozel_fiyat": 13.50}'::jsonb,
    NULL
);

-- 2. Bildirimler (96) — Kritik stok, SKT ve onay uyarıları (biri varsayılan NORMAL öncelikli)
INSERT INTO Bildirimler (hedef_isletme_id, hedef_kullanici_id, tip, oncelik, mesaj, kaynak_tablo, kaynak_kayit_id) VALUES
(
    (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '1234567890'),
    (SELECT kullanici_id FROM Kullanicilar WHERE kullanici_adi = 'zekeriya.admin'),
    'KRITIK_STOK',
    'YUKSEK',
    'DEP-MRK-01 deposunda ürün stoğu minimum seviyenin altına düştü.',
    'Stok_Bakiyeleri',
    1
),
(
    (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '1234567890'),
    NULL,
    'SKT',
    'YUKSEK',
    'LOT-2026-01 partisinin son kullanma tarihine 30 günden az kaldı.',
    'Parti_Lotlar',
    1
),
(
    (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '9876543210'),
    (SELECT kullanici_id FROM Kullanicilar WHERE kullanici_adi = 'marmara.satinalma'),
    'ONAY_BEKLIYOR',
    'NORMAL',
    'SIP-2027-0001 numaralı siparişiniz onay bekliyor.',
    'Siparisler',
    1
);
