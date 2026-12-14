-- Tablo 75: Transfer_Detaylari
-- Modül: M11 Depo işlemleri ve stok defteri | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/M11_*.md dosyasında "75 · Transfer_Detaylari" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Transfer_Detaylari (
    transfer_detay_id SERIAL PRIMARY KEY,
    transfer_id INT NOT NULL REFERENCES Depo_Transferleri(transfer_id),
    varyant_id INT NOT NULL REFERENCES Urun_Varyantlari(varyant_id),
    lot_id INT REFERENCES Parti_Lotlar(lot_id),
    kaynak_lokasyon_id INT NOT NULL REFERENCES Depo_Lokasyonlari(lokasyon_id),
    hedef_lokasyon_id INT REFERENCES Depo_Lokasyonlari(lokasyon_id),
    gonderilen_miktar NUMERIC(14,3) NOT NULL,
    teslim_alinan_miktar NUMERIC(14,3),
    CONSTRAINT chk_transfer_detaylari_gonderilen CHECK (gonderilen_miktar > 0),
    CONSTRAINT chk_transfer_detaylari_teslim CHECK (teslim_alinan_miktar >= 0 AND teslim_alinan_miktar <= gonderilen_miktar),
    CONSTRAINT fk_transfer_detaylari_lot_varyant FOREIGN KEY (lot_id, varyant_id)
        REFERENCES Parti_Lotlar(lot_id, varyant_id)
);
