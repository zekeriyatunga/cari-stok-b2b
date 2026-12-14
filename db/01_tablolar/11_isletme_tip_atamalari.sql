-- Tablo 11: Isletme_Tip_Atamalari
-- Modül: M2 İşletme, şube ve adres | Sahibi: Zekeriya
-- Tanım: docs/veri_sozlugu/M02_*.md dosyasında "11 · Isletme_Tip_Atamalari" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Isletme_Tip_Atamalari (
    isletme_id INT NOT NULL REFERENCES Isletmeler(isletme_id),
    tip_id SMALLINT NOT NULL REFERENCES Isletme_Tipleri(tip_id),
    PRIMARY KEY (isletme_id, tip_id)
);
