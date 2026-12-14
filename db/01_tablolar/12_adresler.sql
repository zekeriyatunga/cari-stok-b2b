-- Tablo 12: Adresler
-- Modül: M2 İşletme, şube ve adres | Sahibi: Zekeriya
-- Tanım: docs/veri_sozlugu/M02_*.md dosyasında "12 · Adresler" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Adresler (
    adres_id SERIAL PRIMARY KEY,
    isletme_id INT NOT NULL REFERENCES Isletmeler(isletme_id),
    ilce_id INT NOT NULL REFERENCES Ilceler(ilce_id),
    adres_tipi VARCHAR(10) NOT NULL,
    baslik VARCHAR(80),
    acik_adres VARCHAR(250) NOT NULL,
    posta_kodu VARCHAR(10),
    CONSTRAINT chk_adresler_tip CHECK (adres_tipi IN ('MERKEZ', 'FATURA', 'SEVK', 'SUBE')),
    CONSTRAINT uq_adresler_adres_isletme UNIQUE (adres_id, isletme_id)
);
