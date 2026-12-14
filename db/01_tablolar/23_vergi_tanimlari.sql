-- Tablo 23: Vergi_Tanimlari
-- Modül: M4 Ürün kataloğu | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/M04_*.md dosyasında "23 · Vergi_Tanimlari" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Vergi_Tanimlari (
    vergi_id SMALLSERIAL PRIMARY KEY,
    vergi_tipi VARCHAR(10) NOT NULL,
    kod VARCHAR(20) NOT NULL UNIQUE,
    ad VARCHAR(80) NOT NULL,
    CONSTRAINT chk_vergi_tanimlari_tip CHECK (vergi_tipi IN ('KDV', 'TEVKIFAT'))
);
