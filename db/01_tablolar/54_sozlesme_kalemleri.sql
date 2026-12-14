-- Tablo 54: Sozlesme_Kalemleri
-- Modül: M7 Teklif ve sözleşme | Sahibi: Zekeriya
-- Tanım: docs/veri_sozlugu/M07_*.md dosyasında "54 · Sozlesme_Kalemleri" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Sozlesme_Kalemleri (
    sozlesme_id INT NOT NULL REFERENCES Cerceve_Sozlesmeler(sozlesme_id),
    varyant_id INT NOT NULL REFERENCES Urun_Varyantlari(varyant_id),
    birim_id SMALLINT NOT NULL REFERENCES Birimler(birim_id),
    taahhut_miktar NUMERIC(14,3) NOT NULL,
    sabit_birim_fiyat NUMERIC(15,2) NOT NULL,
    PRIMARY KEY (sozlesme_id, varyant_id),
    CONSTRAINT chk_sozlesme_kalemleri_miktar CHECK (taahhut_miktar > 0),
    CONSTRAINT chk_sozlesme_kalemleri_fiyat CHECK (sabit_birim_fiyat > 0)
);
