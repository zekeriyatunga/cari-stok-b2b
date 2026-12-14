-- Tablo 68: Paket_Icerikleri
-- Modül: M9 Lojistik ve irsaliye | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/M09_*.md dosyasında "68 · Paket_Icerikleri" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Paket_Icerikleri (
    paket_id INT NOT NULL REFERENCES Sevkiyat_Paketleri(paket_id),
    irsaliye_detay_id INT NOT NULL REFERENCES Irsaliye_Detaylari(irsaliye_detay_id),
    miktar NUMERIC(14,3) NOT NULL,
    PRIMARY KEY (paket_id, irsaliye_detay_id),
    CONSTRAINT chk_paket_icerikleri_miktar CHECK (miktar > 0)
);
