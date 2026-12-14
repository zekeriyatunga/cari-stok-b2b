-- Tablo 72: Kalite_Kontrol_Kriterleri
-- Modül: M10 Üretim ve kalite | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/M10_*.md dosyasında "72 · Kalite_Kontrol_Kriterleri" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Kalite_Kontrol_Kriterleri (
    kriter_id SERIAL PRIMARY KEY,
    kategori_id INT NOT NULL REFERENCES Kategoriler(kategori_id),
    kod VARCHAR(30) NOT NULL,
    ad VARCHAR(100) NOT NULL,
    min_deger NUMERIC(12,4),
    max_deger NUMERIC(12,4),
    kritik_mi BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT uq_kalite_kontrol_kriterleri_kategori_kod UNIQUE (kategori_id, kod),
    CONSTRAINT chk_kalite_kontrol_kriterleri_min_max CHECK (min_deger IS NULL OR max_deger IS NULL OR min_deger <= max_deger)
);
