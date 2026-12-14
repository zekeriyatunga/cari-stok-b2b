-- Tablo 49: Teklif_Talep_Kalemleri
-- Modül: M7 Teklif ve sözleşme | Sahibi: Zekeriya
-- Tanım: docs/veri_sozlugu/M07_*.md dosyasında "49 · Teklif_Talep_Kalemleri" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Teklif_Talep_Kalemleri (
    rfq_kalem_id SERIAL PRIMARY KEY,
    rfq_id INT NOT NULL REFERENCES Teklif_Talepleri(rfq_id),
    urun_id INT NOT NULL REFERENCES Urunler(urun_id),
    birim_id SMALLINT NOT NULL REFERENCES Birimler(birim_id),
    miktar NUMERIC(14,3) NOT NULL,
    hedef_birim_fiyat NUMERIC(15,2),
    teknik_sartname TEXT,
    CONSTRAINT chk_teklif_talep_kalemleri_miktar CHECK (miktar > 0),
    -- hedef fiyat boş olabilir; doluysa sıfırdan büyük olmalı
    CONSTRAINT chk_teklif_talep_kalemleri_hedef_fiyat CHECK (hedef_birim_fiyat > 0)
);
