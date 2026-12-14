-- Tablo 57: Siparis_Detaylari
-- Modül: M8 Sipariş ve rezervasyon | Sahibi: Zekeriya
-- Tanım: docs/veri_sozlugu/M08_*.md dosyasında "57 · Siparis_Detaylari" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Siparis_Detaylari (
    siparis_detay_id SERIAL PRIMARY KEY,
    siparis_id INT NOT NULL REFERENCES Siparisler(siparis_id),
    varyant_id INT NOT NULL REFERENCES Urun_Varyantlari(varyant_id),
    birim_id SMALLINT NOT NULL REFERENCES Birimler(birim_id),
    miktar NUMERIC(14,3) NOT NULL,
    birim_fiyat NUMERIC(15,2) NOT NULL,  -- sipariş anındaki fiyat (anlık görüntü)
    iskonto_orani NUMERIC(5,2) NOT NULL DEFAULT 0,
    kdv_orani NUMERIC(5,2) NOT NULL,  -- sipariş anındaki oran (anlık görüntü)
    mal_fazlasi_mi BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT chk_siparis_detaylari_miktar CHECK (miktar > 0),
    CONSTRAINT chk_siparis_detaylari_fiyat CHECK (birim_fiyat >= 0),
    CONSTRAINT chk_siparis_detaylari_iskonto CHECK (iskonto_orani >= 0 AND iskonto_orani <= 100),
    -- Bileşik FK hedefi: diğer tablolar kalemin hangi varyanta ait olduğunu bu çiftle doğrular
    CONSTRAINT uq_siparis_detaylari_detay_varyant UNIQUE (siparis_detay_id, varyant_id)
);
