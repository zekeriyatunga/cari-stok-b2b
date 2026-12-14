-- Tablo 48: Teklif_Talepleri
-- Modül: M7 Teklif ve sözleşme | Sahibi: Zekeriya
-- Tanım: docs/veri_sozlugu/M07_*.md dosyasında "48 · Teklif_Talepleri" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Teklif_Talepleri (
    rfq_id SERIAL PRIMARY KEY,
    alici_isletme_id INT NOT NULL REFERENCES Isletmeler(isletme_id),
    olusturan_id INT NOT NULL REFERENCES Kullanicilar(kullanici_id),
    rfq_no VARCHAR(30) NOT NULL UNIQUE,
    baslik VARCHAR(150) NOT NULL,
    usul VARCHAR(12) NOT NULL,
    son_teklif_tarihi TIMESTAMPTZ NOT NULL,
    durum VARCHAR(10) NOT NULL,
    CONSTRAINT chk_teklif_talepleri_usul CHECK (usul IN ('ACIK', 'DAVETLI', 'DOGRUDAN')),
    CONSTRAINT chk_teklif_talepleri_durum CHECK (durum IN ('ACIK', 'KAPANDI', 'IPTAL')),
    -- Bileşik FK hedefi: Teklifler tablosu, RFQ'nun alıcısını bu çift üzerinden doğrular
    CONSTRAINT uq_teklif_talepleri_rfq_alici UNIQUE (rfq_id, alici_isletme_id)
);
