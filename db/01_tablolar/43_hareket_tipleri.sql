-- Tablo 43: Hareket_Tipleri
-- Modül: M6 Depo yapısı ve envanter | Sahibi: Bugra
-- Tanım: docs/veri_sozlugu/M06_*.md dosyasında "43 · Hareket_Tipleri" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Hareket_Tipleri (
    hareket_tipi_id SMALLSERIAL PRIMARY KEY,
    kod VARCHAR(20) NOT NULL UNIQUE,
    ad VARCHAR(60) NOT NULL,
    yon SMALLINT NOT NULL,
    CONSTRAINT chk_hareket_tipleri_yon CHECK (yon IN (-1, 1))
);
