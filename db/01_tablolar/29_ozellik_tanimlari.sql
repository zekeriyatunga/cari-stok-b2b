-- Tablo 29: Ozellik_Tanimlari
-- Modül: M4 Ürün kataloğu | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/M04_*.md dosyasında "29 · Ozellik_Tanimlari" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Ozellik_Tanimlari (
    ozellik_id SERIAL PRIMARY KEY,
    kategori_id INT NOT NULL REFERENCES Kategoriler(kategori_id),
    kod VARCHAR(40) NOT NULL,
    ad VARCHAR(100) NOT NULL,
    veri_tipi VARCHAR(10) NOT NULL,
    birim_etiketi VARCHAR(20),
    zorunlu_mu BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT chk_ozellik_tanimlari_veri_tipi CHECK (veri_tipi IN ('METIN', 'SAYI', 'TARIH', 'MANTIKSAL')),
    CONSTRAINT uq_ozellik_tanimlari_kategori_kod UNIQUE (kategori_id, kod)
);
