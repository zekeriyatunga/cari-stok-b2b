-- Tablo 74: Depo_Transferleri
-- Modül: M11 Depo işlemleri ve stok defteri | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/M11_*.md dosyasında "74 · Depo_Transferleri" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Depo_Transferleri (
    transfer_id SERIAL PRIMARY KEY,
    transfer_no VARCHAR(30) NOT NULL UNIQUE,
    kaynak_depo_id INT NOT NULL REFERENCES Depolar(depo_id),
    hedef_depo_id INT NOT NULL REFERENCES Depolar(depo_id),
    talep_eden_id INT NOT NULL REFERENCES Kullanicilar(kullanici_id),
    onaylayan_id INT REFERENCES Kullanicilar(kullanici_id),
    durum VARCHAR(10) NOT NULL,
    talep_tarihi TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT chk_depo_transferleri_durum CHECK (durum IN ('TALEP', 'ONAY', 'YOLDA', 'TAMAM', 'IPTAL')),
    CONSTRAINT chk_depo_transferleri_kaynak_hedef CHECK (kaynak_depo_id <> hedef_depo_id)
);
