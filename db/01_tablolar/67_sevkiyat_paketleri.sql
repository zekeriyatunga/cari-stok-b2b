-- Tablo 67: Sevkiyat_Paketleri
-- Modül: M9 Lojistik ve irsaliye | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/M09_*.md dosyasında "67 · Sevkiyat_Paketleri" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Sevkiyat_Paketleri (
    paket_id SERIAL PRIMARY KEY,
    sevkiyat_id INT NOT NULL REFERENCES Sevkiyatlar(sevkiyat_id),
    sscc CHAR(18) NOT NULL UNIQUE,
    kap_tipi VARCHAR(10) NOT NULL,
    brut_agirlik_kg NUMERIC(10,2),
    CONSTRAINT chk_sevkiyat_paketleri_sscc CHECK (sscc ~ '^[0-9]{18}$'),
    CONSTRAINT chk_sevkiyat_paketleri_kap_tipi CHECK (kap_tipi IN ('KOLI', 'PALET', 'KONTEYNER')),
    CONSTRAINT chk_sevkiyat_paketleri_agirlik CHECK (brut_agirlik_kg > 0)
);
