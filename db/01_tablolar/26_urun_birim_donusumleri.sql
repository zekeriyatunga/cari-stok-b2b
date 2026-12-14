-- Tablo 26: Urun_Birim_Donusumleri
-- Modül: M4 Ürün kataloğu | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/M04_*.md dosyasında "26 · Urun_Birim_Donusumleri" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Urun_Birim_Donusumleri (
    donusum_id SERIAL PRIMARY KEY,
    urun_id INT NOT NULL REFERENCES Urunler(urun_id),
    birim_id SMALLINT NOT NULL REFERENCES Birimler(birim_id),
    carpan NUMERIC(12,4) NOT NULL,
    barkod VARCHAR(20) UNIQUE,
    agirlik_kg NUMERIC(10,3),
    hacim_desi NUMERIC(10,3),
    CONSTRAINT chk_urun_birim_donusumleri_carpan CHECK (carpan > 0),
    CONSTRAINT uq_urun_birim_donusumleri_urun_birim UNIQUE (urun_id, birim_id)
);
