-- Tablo 69: Receteler
-- Modül: M10 Üretim ve kalite | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/M10_*.md dosyasında "69 · Receteler" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Receteler (
    recete_id SERIAL PRIMARY KEY,
    mamul_varyant_id INT NOT NULL REFERENCES Urun_Varyantlari(varyant_id),
    kod VARCHAR(30) NOT NULL UNIQUE,
    versiyon SMALLINT NOT NULL DEFAULT 1,
    standart_miktar NUMERIC(12,3) NOT NULL DEFAULT 1,
    aktif_mi BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT chk_receteler_miktar CHECK (standart_miktar > 0),
    CONSTRAINT uq_receteler_mamul_versiyon UNIQUE (mamul_varyant_id, versiyon)
);
