-- Tablo 22: Birimler
-- Modül: M4 Ürün kataloğu | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/M04_*.md dosyasında "22 · Birimler" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Birimler (
    birim_id SMALLSERIAL PRIMARY KEY,
    kod VARCHAR(10) NOT NULL UNIQUE,
    ad VARCHAR(40) NOT NULL,
    unece_kodu VARCHAR(5),
    kesirli_mi BOOLEAN NOT NULL DEFAULT FALSE
);
