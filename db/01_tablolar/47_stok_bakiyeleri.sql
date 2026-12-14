-- Tablo 47: Stok_Bakiyeleri
-- Modül: M6 Depo yapısı ve envanter | Sahibi: Bugra
-- Tanım: docs/veri_sozlugu/M06_*.md dosyasında "47 · Stok_Bakiyeleri" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Stok_Bakiyeleri (
    stok_id BIGSERIAL PRIMARY KEY,
    varyant_id INT NOT NULL REFERENCES Urun_Varyantlari(varyant_id),
    lokasyon_id INT NOT NULL REFERENCES Depo_Lokasyonlari(lokasyon_id),
    lot_id INT REFERENCES Parti_Lotlar(lot_id),
    fiziksel_miktar NUMERIC(14,3) NOT NULL DEFAULT 0,
    rezerve_miktar NUMERIC(14,3) NOT NULL DEFAULT 0,
    kullanilabilir_miktar NUMERIC(14,3) GENERATED ALWAYS AS (fiziksel_miktar - rezerve_miktar) STORED,
    CONSTRAINT chk_stok_bakiyeleri_fiziksel CHECK (fiziksel_miktar >= 0),
    CONSTRAINT chk_stok_bakiyeleri_rezerve CHECK (rezerve_miktar >= 0),
    -- PostgreSQL 15+ özelliği: lot_id NULL olan aynı ürün-lokasyon satırlarının tekrarını da engeller
    CONSTRAINT uq_stok_bakiyeleri_varyant_lokasyon_lot UNIQUE NULLS NOT DISTINCT (varyant_id, lokasyon_id, lot_id),
    CONSTRAINT chk_stok_bakiyeleri_rezerve_fiziksel CHECK (rezerve_miktar <= fiziksel_miktar),
    CONSTRAINT fk_stok_bakiyeleri_lot_varyant
        FOREIGN KEY (lot_id, varyant_id)
        REFERENCES Parti_Lotlar(lot_id, varyant_id)
);
