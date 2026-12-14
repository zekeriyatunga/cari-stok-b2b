-- Tablo 27: Muadil_Gruplari
-- Modül: M4 Ürün kataloğu | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/M04_*.md dosyasında "27 · Muadil_Gruplari" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Muadil_Gruplari (
    grup_id SERIAL PRIMARY KEY,
    kod VARCHAR(30) NOT NULL UNIQUE,
    iliski_tipi VARCHAR(15) NOT NULL,
    aciklama VARCHAR(255),
    CONSTRAINT chk_muadil_gruplari_iliski_tipi CHECK (iliski_tipi IN ('BIREBIR', 'ETKEN_ESDEGER', 'OEM'))
);
