-- Tablo 70: Recete_Bilesenleri
-- Modül: M10 Üretim ve kalite | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/M10_*.md dosyasında "70 · Recete_Bilesenleri" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Recete_Bilesenleri (
    recete_id INT NOT NULL REFERENCES Receteler(recete_id),
    bilesen_varyant_id INT NOT NULL REFERENCES Urun_Varyantlari(varyant_id),
    birim_id SMALLINT NOT NULL REFERENCES Birimler(birim_id),
    miktar NUMERIC(14,4) NOT NULL,
    fire_orani NUMERIC(5,2) NOT NULL DEFAULT 0,
    PRIMARY KEY (recete_id, bilesen_varyant_id),
    CONSTRAINT chk_recete_bilesenleri_miktar CHECK (miktar > 0),
    CONSTRAINT chk_recete_bilesenleri_fire CHECK (fire_orani >= 0 AND fire_orani <= 100)
);
