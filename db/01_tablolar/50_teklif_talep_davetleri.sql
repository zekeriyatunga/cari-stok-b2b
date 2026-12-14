-- Tablo 50: Teklif_Talep_Davetleri
-- Modül: M7 Teklif ve sözleşme | Sahibi: Zekeriya
-- Tanım: docs/veri_sozlugu/M07_*.md dosyasında "50 · Teklif_Talep_Davetleri" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Teklif_Talep_Davetleri (
    rfq_id INT NOT NULL REFERENCES Teklif_Talepleri(rfq_id),
    satici_isletme_id INT NOT NULL REFERENCES Isletmeler(isletme_id),
    davet_tarihi TIMESTAMPTZ NOT NULL DEFAULT now(),
    PRIMARY KEY (rfq_id, satici_isletme_id)
);
