-- Tablo 81: Iade_Nedenleri
-- Modül: M12 Fatura ve iade | Sahibi: Emin
-- Tanım: docs/veri_sozlugu/M12_*.md dosyasında "81 · Iade_Nedenleri" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Iade_Nedenleri (
    neden_id SMALLSERIAL PRIMARY KEY,
    kod VARCHAR(20) NOT NULL UNIQUE,
    ad VARCHAR(100) NOT NULL,
    kusurlu_mal_mi BOOLEAN NOT NULL DEFAULT FALSE
);