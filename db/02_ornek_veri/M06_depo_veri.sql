-- Modül M6 Örnek Verileri: Depo Yapısı ve Envanter
-- Sahibi: Bugra
-- Ön koşul: db/kur.sql yüklenmiş olmalıdır.
-- Not: Kimlik (PK) sütunlarına değer verilmez, otomatik artar.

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
