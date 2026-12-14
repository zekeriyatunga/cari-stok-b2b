-- Tablo 65: Irsaliye_Detaylari
-- Modül: M9 Lojistik ve irsaliye | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/M09_*.md dosyasında "65 · Irsaliye_Detaylari" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Irsaliye_Detaylari (
    irsaliye_detay_id SERIAL PRIMARY KEY,
    irsaliye_id INT NOT NULL REFERENCES Irsaliyeler(irsaliye_id),
    siparis_detay_id INT,
    varyant_id INT NOT NULL REFERENCES Urun_Varyantlari(varyant_id),
    lot_id INT REFERENCES Parti_Lotlar(lot_id),
    birim_id SMALLINT NOT NULL REFERENCES Birimler(birim_id),
    miktar NUMERIC(14,3) NOT NULL,
    kaynak_lokasyon_id INT REFERENCES Depo_Lokasyonlari(lokasyon_id),
    hedef_lokasyon_id INT REFERENCES Depo_Lokasyonlari(lokasyon_id),
    teslim_alinan_miktar NUMERIC(14,3),
    CONSTRAINT chk_irsaliye_detaylari_miktar CHECK (miktar > 0),
    CONSTRAINT chk_irsaliye_detaylari_teslim CHECK (teslim_alinan_miktar >= 0 AND teslim_alinan_miktar <= miktar),
    CONSTRAINT chk_irsaliye_detaylari_lokasyon CHECK (num_nonnulls(kaynak_lokasyon_id, hedef_lokasyon_id) >= 1),
    CONSTRAINT fk_irsaliye_detaylari_siparis_varyant FOREIGN KEY (siparis_detay_id, varyant_id)
        REFERENCES Siparis_Detaylari(siparis_detay_id, varyant_id),
    CONSTRAINT fk_irsaliye_detaylari_lot_varyant FOREIGN KEY (lot_id, varyant_id)
        REFERENCES Parti_Lotlar(lot_id, varyant_id)
);
