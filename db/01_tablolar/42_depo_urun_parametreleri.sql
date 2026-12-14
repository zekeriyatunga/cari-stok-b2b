-- Tablo 42: Depo_Urun_Parametreleri
-- Modül: M6 Depo yapısı ve envanter | Sahibi: Bugra
-- Tanım: docs/veri_sozlugu/M06_*.md dosyasında "42 · Depo_Urun_Parametreleri" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Depo_Urun_Parametreleri (
    depo_id INT NOT NULL REFERENCES Depolar(depo_id),
    varyant_id INT NOT NULL REFERENCES Urun_Varyantlari(varyant_id),
    min_stok NUMERIC(14,3) NOT NULL DEFAULT 0,
    max_stok NUMERIC(14,3),
    yeniden_siparis_miktari NUMERIC(14,3),
    PRIMARY KEY (depo_id, varyant_id),
    CONSTRAINT chk_depo_urun_parametreleri_min_stok CHECK (min_stok >= 0),
    CONSTRAINT chk_depo_urun_parametreleri_max_stok CHECK (max_stok IS NULL OR max_stok >= min_stok),
    CONSTRAINT chk_depo_urun_parametreleri_yeniden_siparis CHECK (yeniden_siparis_miktari IS NULL OR yeniden_siparis_miktari > 0)
);
