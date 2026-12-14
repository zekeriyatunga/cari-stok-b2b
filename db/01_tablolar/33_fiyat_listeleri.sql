-- Tablo 33: Fiyat_Listeleri
-- Modül: M5 Fiyat ve kampanya | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/M05_*.md dosyasında "33 · Fiyat_Listeleri" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Fiyat_Listeleri (
    fiyat_listesi_id SERIAL PRIMARY KEY,
    satici_isletme_id INT NOT NULL REFERENCES Isletmeler(isletme_id),
    para_birimi_id SMALLINT NOT NULL REFERENCES Para_Birimleri(para_birimi_id),
    kod VARCHAR(30) NOT NULL,
    ad VARCHAR(100) NOT NULL,
    baslangic DATE NOT NULL,
    bitis DATE,
    CONSTRAINT uq_fiyat_listeleri_satici_kod UNIQUE (satici_isletme_id, kod),
    CONSTRAINT chk_fiyat_listeleri_tarih CHECK (bitis IS NULL OR bitis >= baslangic)
);
