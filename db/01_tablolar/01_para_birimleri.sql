-- Tablo 01: Para_Birimleri
-- Modül: M1 Referans veriler | Sahibi: Emin
-- Tanım: docs/veri_sozlugu/M01_*.md dosyasında "01 · Para_Birimleri" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Para_Birimleri (
    -- Otomatik artan birincil anahtar; SMALLSERIAL küçük bir tablo için yeterli
    para_birimi_id SMALLSERIAL PRIMARY KEY,
    -- ISO kodu (TRY, USD, EUR) tam 3 karakter ve benzersiz olmalı
    kod_iso CHAR(3) NOT NULL UNIQUE,
    ad VARCHAR(40) NOT NULL,
    sembol VARCHAR(5) NOT NULL
);
