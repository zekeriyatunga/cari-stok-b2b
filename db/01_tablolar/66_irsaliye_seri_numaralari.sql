-- Tablo 66: Irsaliye_Seri_Numaralari
-- Modül: M9 Lojistik ve irsaliye | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/M09_*.md dosyasında "66 · Irsaliye_Seri_Numaralari" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Irsaliye_Seri_Numaralari (
    irsaliye_detay_id INT NOT NULL REFERENCES Irsaliye_Detaylari(irsaliye_detay_id),
    seri_id INT NOT NULL REFERENCES Seri_Numaralari(seri_id),
    PRIMARY KEY (irsaliye_detay_id, seri_id)
);
