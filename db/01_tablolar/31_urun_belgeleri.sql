-- Tablo 31: Urun_Belgeleri
-- Modül: M4 Ürün kataloğu | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/M04_*.md dosyasında "31 · Urun_Belgeleri" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Urun_Belgeleri (
    belge_id SERIAL PRIMARY KEY,
    urun_id INT NOT NULL REFERENCES Urunler(urun_id),
    belge_tipi VARCHAR(10) NOT NULL,
    belge_no VARCHAR(80) NOT NULL,
    veren_kurum VARCHAR(120),
    gecerlilik_baslangic DATE NOT NULL,
    gecerlilik_bitis DATE,
    sevk_icin_zorunlu_mu BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT chk_urun_belgeleri_tip CHECK (belge_tipi IN ('CE', 'ISO', 'TSE', 'MSDS', 'UTS', 'HELAL')),
    CONSTRAINT uq_urun_belgeleri_urun_tip_no UNIQUE (urun_id, belge_tipi, belge_no),
    CONSTRAINT chk_urun_belgeleri_tarih CHECK (gecerlilik_bitis IS NULL OR gecerlilik_bitis >= gecerlilik_baslangic)
);
