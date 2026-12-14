-- Tablo 37: Kampanyalar
-- Modül: M5 Fiyat ve kampanya | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/M05_*.md dosyasında "37 · Kampanyalar" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Kampanyalar (
    kampanya_id SERIAL PRIMARY KEY,
    satici_isletme_id INT NOT NULL REFERENCES Isletmeler(isletme_id),
    kod VARCHAR(30) NOT NULL UNIQUE,
    ad VARCHAR(120) NOT NULL,
    kampanya_tipi VARCHAR(15) NOT NULL,
    baslangic DATE NOT NULL,
    bitis DATE NOT NULL,
    min_sepet_tutari NUMERIC(15,2),
    indirim_orani NUMERIC(5,2),
    CONSTRAINT chk_kampanyalar_tip CHECK (kampanya_tipi IN ('MAL_FAZLASI', 'SEPET_ISKONTO')),
    CONSTRAINT chk_kampanyalar_min_sepet CHECK (min_sepet_tutari >= 0),
    CONSTRAINT chk_kampanyalar_indirim CHECK (indirim_orani >= 0 AND indirim_orani <= 100),
    CONSTRAINT chk_kampanyalar_tarih CHECK (bitis >= baslangic),
    CONSTRAINT chk_kampanyalar_tip_oran CHECK ((kampanya_tipi = 'SEPET_ISKONTO') = (indirim_orani IS NOT NULL))
);
