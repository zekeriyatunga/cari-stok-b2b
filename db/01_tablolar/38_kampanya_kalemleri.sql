-- Tablo 38: Kampanya_Kalemleri
-- Modül: M5 Fiyat ve kampanya | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/M05_*.md dosyasında "38 · Kampanya_Kalemleri" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Kampanya_Kalemleri (
    kampanya_id INT NOT NULL REFERENCES Kampanyalar(kampanya_id),
    varyant_id INT NOT NULL REFERENCES Urun_Varyantlari(varyant_id),
    al_miktar NUMERIC(12,3) NOT NULL,
    bedelsiz_miktar NUMERIC(12,3) NOT NULL,
    PRIMARY KEY (kampanya_id, varyant_id),
    CONSTRAINT chk_kampanya_kalemleri_al CHECK (al_miktar > 0),
    CONSTRAINT chk_kampanya_kalemleri_bedelsiz CHECK (bedelsiz_miktar > 0)
);
