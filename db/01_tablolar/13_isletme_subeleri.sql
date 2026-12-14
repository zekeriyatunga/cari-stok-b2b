-- Tablo 13: Isletme_Subeleri
-- Modül: M2 İşletme, şube ve adres | Sahibi: Zekeriya
-- Tanım: docs/veri_sozlugu/M02_*.md dosyasında "13 · Isletme_Subeleri" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Isletme_Subeleri (
    sube_id SERIAL PRIMARY KEY,
    isletme_id INT NOT NULL REFERENCES Isletmeler(isletme_id),
    adres_id INT NOT NULL,
    sube_kodu VARCHAR(20) NOT NULL,
    ad VARCHAR(120) NOT NULL,
    merkez_mi BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT uq_isletme_subeleri_kod UNIQUE (isletme_id, sube_kodu),
    CONSTRAINT fk_isletme_subeleri_adres_isletme
        FOREIGN KEY (adres_id, isletme_id)
        REFERENCES Adresler(adres_id, isletme_id)
);

CREATE UNIQUE INDEX uq_isletme_subeleri_tek_merkez
    ON Isletme_Subeleri (isletme_id)
    WHERE merkez_mi;
