-- Tablo 44: Parti_Lotlar
-- Modül: M6 Depo yapısı ve envanter | Sahibi: Bugra
-- Tanım: docs/veri_sozlugu/M06_*.md dosyasında "44 · Parti_Lotlar" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Parti_Lotlar (
    lot_id SERIAL PRIMARY KEY,
    varyant_id INT NOT NULL REFERENCES Urun_Varyantlari(varyant_id),
    tedarikci_isletme_id INT REFERENCES Isletmeler(isletme_id),
    lot_no VARCHAR(50) NOT NULL,
    uretim_tarihi DATE,
    son_kullanma_tarihi DATE,
    kalite_durumu VARCHAR(10) NOT NULL DEFAULT 'KARANTINA',
    CONSTRAINT chk_parti_lotlar_kalite CHECK (kalite_durumu IN ('KARANTINA', 'ONAYLI', 'RED')),
    CONSTRAINT uq_parti_lotlar_varyant_lot UNIQUE (varyant_id, lot_no),
    -- Bileşik FK hedefi: seri no, stok bakiyesi ve irsaliye kalemleri lotun doğru ürüne ait olduğunu buradan doğrular
    CONSTRAINT uq_parti_lotlar_lot_varyant UNIQUE (lot_id, varyant_id),
    CONSTRAINT chk_parti_lotlar_tarih CHECK (son_kullanma_tarihi IS NULL OR uretim_tarihi IS NULL OR son_kullanma_tarihi > uretim_tarihi)
);
