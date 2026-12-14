-- Tablo 08: Sektorler
-- Modül: M1 Referans veriler | Sahibi: Emin
-- Tanım: docs/veri_sozlugu/M01_*.md dosyasında "08 · Sektorler" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Sektorler (
    sektor_id SMALLSERIAL PRIMARY KEY,
    -- Sektör kodu (MEDIKAL, GIDA) benzersizdir
    kod VARCHAR(20) NOT NULL UNIQUE,
    ad VARCHAR(100) NOT NULL,
    -- NACE kodu isteğe bağlıdır, boş olabilir
    nace_kodu VARCHAR(10)
);
