-- Tablo 45: Seri_Numaralari
-- Modül: M6 Depo yapısı ve envanter | Sahibi: Bugra
-- Tanım: docs/veri_sozlugu/M06_*.md dosyasında "45 · Seri_Numaralari" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Seri_Numaralari (
    seri_id SERIAL PRIMARY KEY,
    varyant_id INT NOT NULL REFERENCES Urun_Varyantlari(varyant_id),
    lot_id INT REFERENCES Parti_Lotlar(lot_id),
    seri_no VARCHAR(80) NOT NULL,
    uts_no VARCHAR(100) UNIQUE,
    mevcut_lokasyon_id INT REFERENCES Depo_Lokasyonlari(lokasyon_id),
    durum VARCHAR(10) NOT NULL,
    garanti_bitis DATE,
    CONSTRAINT chk_seri_numaralari_durum CHECK (durum IN ('STOKTA', 'SATILDI', 'SERVISTE', 'HURDA')),
    CONSTRAINT uq_seri_numaralari_varyant_seri UNIQUE (varyant_id, seri_no),
    -- Ürün yalnızca STOKTA iken mevcut_lokasyon_id dolu olur; stokta değilken lokasyon boş olmak zorundadır
    CONSTRAINT chk_seri_numaralari_stok_lokasyon CHECK ((durum = 'STOKTA') = (mevcut_lokasyon_id IS NOT NULL)),
    -- Bileşik FK: lot boş değilse seçilen lotun ilgili ürün varyantına ait olmasını zorunlu kılar
    CONSTRAINT fk_seri_numaralari_lot_varyant
        FOREIGN KEY (lot_id, varyant_id)
        REFERENCES Parti_Lotlar(lot_id, varyant_id)
);
