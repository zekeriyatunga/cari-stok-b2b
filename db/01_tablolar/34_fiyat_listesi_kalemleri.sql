-- Tablo 34: Fiyat_Listesi_Kalemleri
-- Modül: M5 Fiyat ve kampanya | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/M05_*.md dosyasında "34 · Fiyat_Listesi_Kalemleri" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Fiyat_Listesi_Kalemleri (
    kalem_id SERIAL PRIMARY KEY,
    fiyat_listesi_id INT NOT NULL REFERENCES Fiyat_Listeleri(fiyat_listesi_id),
    varyant_id INT NOT NULL REFERENCES Urun_Varyantlari(varyant_id),
    birim_id SMALLINT NOT NULL REFERENCES Birimler(birim_id),
    min_miktar NUMERIC(12,3) NOT NULL DEFAULT 1,
    max_miktar NUMERIC(12,3),
    birim_fiyat NUMERIC(15,2) NOT NULL,
    CONSTRAINT chk_fiyat_listesi_kalemleri_min CHECK (min_miktar > 0),
    CONSTRAINT chk_fiyat_listesi_kalemleri_max CHECK (max_miktar > min_miktar),
    CONSTRAINT chk_fiyat_listesi_kalemleri_fiyat CHECK (birim_fiyat > 0),
    CONSTRAINT ex_fiyat_listesi_kalemleri_cakisma EXCLUDE USING gist (fiyat_listesi_id WITH =, varyant_id WITH =, birim_id WITH =, numrange(min_miktar, max_miktar) WITH &&)
);
