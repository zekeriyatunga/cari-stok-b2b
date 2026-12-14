-- Tablo 21: Markalar
-- Modül: M4 Ürün kataloğu | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/M04_*.md dosyasında "21 · Markalar" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Markalar (
    marka_id SERIAL PRIMARY KEY,
    kod VARCHAR(30) NOT NULL UNIQUE,
    ad VARCHAR(100) NOT NULL,
    mensei_ulke_id SMALLINT REFERENCES Ulkeler(ulke_id)
);
