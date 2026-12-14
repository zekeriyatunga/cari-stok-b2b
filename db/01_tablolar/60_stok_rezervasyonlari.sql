-- Tablo 60: Stok_Rezervasyonlari
-- Modül: M8 Sipariş ve rezervasyon | Sahibi: Zekeriya
-- Tanım: docs/veri_sozlugu/M08_*.md dosyasında "60 · Stok_Rezervasyonlari" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Stok_Rezervasyonlari (
    rezervasyon_id BIGSERIAL PRIMARY KEY,
    siparis_detay_id INT NOT NULL REFERENCES Siparis_Detaylari(siparis_detay_id),
    lokasyon_id INT NOT NULL REFERENCES Depo_Lokasyonlari(lokasyon_id),
    lot_id INT REFERENCES Parti_Lotlar(lot_id),
    miktar NUMERIC(14,3) NOT NULL,  -- temel birim cinsinden
    durum VARCHAR(10) NOT NULL DEFAULT 'AKTIF',
    olusturma_tarihi TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT chk_stok_rezervasyonlari_miktar CHECK (miktar > 0),
    CONSTRAINT chk_stok_rezervasyonlari_durum CHECK (durum IN ('AKTIF', 'SEVK', 'IPTAL'))
);
