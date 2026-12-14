-- Tablo 77: Stok_Sayim_Detaylari
-- Modül: M11 Depo işlemleri ve stok defteri | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/M11_*.md dosyasında "77 · Stok_Sayim_Detaylari" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Stok_Sayim_Detaylari (
    sayim_detay_id SERIAL PRIMARY KEY,
    sayim_id INT NOT NULL REFERENCES Stok_Sayimlari(sayim_id),
    lokasyon_id INT NOT NULL REFERENCES Depo_Lokasyonlari(lokasyon_id),
    varyant_id INT NOT NULL REFERENCES Urun_Varyantlari(varyant_id),
    lot_id INT REFERENCES Parti_Lotlar(lot_id),
    sistem_miktari NUMERIC(14,3) NOT NULL,
    sayilan_miktar NUMERIC(14,3) NOT NULL,
    fark NUMERIC(14,3) GENERATED ALWAYS AS (sayilan_miktar - sistem_miktari) STORED,
    CONSTRAINT chk_stok_sayim_detaylari_sayilan CHECK (sayilan_miktar >= 0),
    CONSTRAINT uq_stok_sayim_detaylari_satir UNIQUE NULLS NOT DISTINCT (sayim_id, lokasyon_id, varyant_id, lot_id),
    CONSTRAINT fk_stok_sayim_detaylari_lot_varyant FOREIGN KEY (lot_id, varyant_id)
        REFERENCES Parti_Lotlar(lot_id, varyant_id)
);
