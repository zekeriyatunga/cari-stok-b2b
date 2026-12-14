-- Tablo 06: Bankalar
-- Modül: M1 Referans veriler | Sahibi: Emin
-- Tanım: docs/veri_sozlugu/M01_*.md dosyasında "06 · Bankalar" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Bankalar (
    banka_id SMALLSERIAL PRIMARY KEY,
    -- EFT kodu bankayı tek başına tanımlar, tekrar edemez
    eft_kodu VARCHAR(5) NOT NULL UNIQUE,
    ad VARCHAR(100) NOT NULL
);
