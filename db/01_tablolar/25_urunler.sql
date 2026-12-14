-- Tablo 25: Urunler
-- Modül: M4 Ürün kataloğu | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/M04_*.md dosyasında "25 · Urunler" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Urunler (
    urun_id SERIAL PRIMARY KEY,
    tanimlayan_isletme_id INT NOT NULL REFERENCES Isletmeler(isletme_id),
    kategori_id INT NOT NULL REFERENCES Kategoriler(kategori_id),
    marka_id INT REFERENCES Markalar(marka_id),
    temel_birim_id SMALLINT NOT NULL REFERENCES Birimler(birim_id),
    kdv_vergi_id SMALLINT NOT NULL REFERENCES Vergi_Tanimlari(vergi_id),
    urun_kodu VARCHAR(40) NOT NULL,
    ad VARCHAR(200) NOT NULL,
    gtip_kodu VARCHAR(12),
    urun_tipi VARCHAR(12) NOT NULL,
    aktif_mi BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT chk_urunler_tip CHECK (urun_tipi IN ('TICARI', 'HAMMADDE', 'YARI_MAMUL', 'MAMUL', 'SET')),
    CONSTRAINT uq_urunler_isletme_kod UNIQUE (tanimlayan_isletme_id, urun_kodu)
);
