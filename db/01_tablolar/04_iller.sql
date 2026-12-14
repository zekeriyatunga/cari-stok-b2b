-- Tablo 04: Iller
-- Modül: M1 Referans veriler | Sahibi: Emin
-- Tanım: docs/veri_sozlugu/M01_*.md dosyasında "04 · Iller" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Iller (
    il_id SERIAL PRIMARY KEY,
    ulke_id SMALLINT NOT NULL REFERENCES Ulkeler(ulke_id),
    plaka_kodu VARCHAR(5),
    ad VARCHAR(80) NOT NULL,
    CONSTRAINT uq_iller_ulke_ad UNIQUE (ulke_id, ad)
);
