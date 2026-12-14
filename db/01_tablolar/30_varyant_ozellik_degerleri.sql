-- Tablo 30: Varyant_Ozellik_Degerleri
-- Modül: M4 Ürün kataloğu | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/M04_*.md dosyasında "30 · Varyant_Ozellik_Degerleri" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Varyant_Ozellik_Degerleri (
    varyant_id INT NOT NULL REFERENCES Urun_Varyantlari(varyant_id),
    ozellik_id INT NOT NULL REFERENCES Ozellik_Tanimlari(ozellik_id),
    deger_metin VARCHAR(255),
    deger_sayi NUMERIC(15,4),
    deger_tarih DATE,
    deger_mantiksal BOOLEAN,
    PRIMARY KEY (varyant_id, ozellik_id),
    CONSTRAINT chk_varyant_ozellik_degerleri_tek_deger CHECK (num_nonnulls(deger_metin, deger_sayi, deger_tarih, deger_mantiksal) = 1)
);
