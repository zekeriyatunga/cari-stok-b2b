-- Tablo 76: Stok_Sayimlari
-- Modül: M11 Depo işlemleri ve stok defteri | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/M11_*.md dosyasında "76 · Stok_Sayimlari" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Stok_Sayimlari (
    sayim_id SERIAL PRIMARY KEY,
    sayim_no VARCHAR(30) NOT NULL UNIQUE,
    depo_id INT NOT NULL REFERENCES Depolar(depo_id),
    sayim_tipi VARCHAR(10) NOT NULL,
    sorumlu_id INT NOT NULL REFERENCES Kullanicilar(kullanici_id),
    baslangic TIMESTAMPTZ NOT NULL,
    durum VARCHAR(10) NOT NULL,
    CONSTRAINT chk_stok_sayimlari_tip CHECK (sayim_tipi IN ('ACILIS', 'GENEL', 'ROTASYON', 'SPOT')),
    CONSTRAINT chk_stok_sayimlari_durum CHECK (durum IN ('ACIK', 'ONAYLANDI', 'IPTAL'))
);
