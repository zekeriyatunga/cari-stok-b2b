-- Tablo 35: Fiyat_Listesi_Musterileri
-- Modül: M5 Fiyat ve kampanya | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/M05_*.md dosyasında "35 · Fiyat_Listesi_Musterileri" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Fiyat_Listesi_Musterileri (
    fiyat_listesi_id INT NOT NULL REFERENCES Fiyat_Listeleri(fiyat_listesi_id),
    alici_isletme_id INT NOT NULL REFERENCES Isletmeler(isletme_id),
    oncelik SMALLINT NOT NULL DEFAULT 1,
    PRIMARY KEY (fiyat_listesi_id, alici_isletme_id)
);
