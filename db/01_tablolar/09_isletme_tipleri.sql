-- Tablo 09: Isletme_Tipleri
-- Modül: M2 İşletme, şube ve adres | Sahibi: Zekeriya
-- Tanım: docs/veri_sozlugu/M02_*.md dosyasında "09 · Isletme_Tipleri" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Isletme_Tipleri (
    tip_id SMALLSERIAL PRIMARY KEY,
    kod VARCHAR(20) NOT NULL UNIQUE,
    ad VARCHAR(60) NOT NULL
);
