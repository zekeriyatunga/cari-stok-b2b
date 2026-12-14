-- Tablo 02: Doviz_Kurlari
-- Modül: M1 Referans veriler | Sahibi: Emin
-- Tanım: docs/veri_sozlugu/M01_*.md dosyasında "02 · Doviz_Kurlari" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Doviz_Kurlari (
    kur_id SERIAL PRIMARY KEY,
    -- Kurun hangi para birimine ait olduğunu gösterir; para birimi silinmeden kur silinmeli
    para_birimi_id SMALLINT NOT NULL REFERENCES Para_Birimleri(para_birimi_id),
    kur_tarihi DATE NOT NULL,
    alis NUMERIC(12,4) NOT NULL,
    satis NUMERIC(12,4) NOT NULL,
    -- Alış kuru sıfır veya negatif olamaz
    CONSTRAINT chk_doviz_kurlari_alis_pozitif CHECK (alis > 0),
    -- Satış kuru alıştan küçük olamaz; bu CHECK aynı satırdaki iki sütunu birbiriyle karşılaştırır
    CONSTRAINT chk_doviz_kurlari_satis_ge_alis CHECK (satis >= alis),
    -- Aynı para birimi için aynı güne ikinci bir kur girilemez
    CONSTRAINT uq_doviz_kurlari_pb_tarih UNIQUE (para_birimi_id, kur_tarihi)
);
