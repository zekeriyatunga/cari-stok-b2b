-- Tablo 05: Ilceler
-- Modül: M1 Referans veriler | Sahibi: Emin
-- Tanım: docs/veri_sozlugu/M01_*.md dosyasında "05 · Ilceler" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Ilceler (
    ilce_id SERIAL PRIMARY KEY,
    -- Her ilçe bir ile bağlıdır
    il_id INT NOT NULL REFERENCES Iller(il_id),
    ad VARCHAR(80) NOT NULL,
    -- Aynı ilde aynı isimde iki ilçe olamaz; farklı illerde olabilir
    CONSTRAINT uq_ilceler_il_ad UNIQUE (il_id, ad)
);
