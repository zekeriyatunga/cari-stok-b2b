-- Tablo 10: Isletmeler
-- Modül: M2 İşletme, şube ve adres | Sahibi: Zekeriya
-- Tanım: docs/veri_sozlugu/M02_*.md dosyasında "10 · Isletmeler" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Isletmeler (
    isletme_id SERIAL PRIMARY KEY,
    vergi_no VARCHAR(11) NOT NULL UNIQUE,
    vergi_dairesi_id INT NOT NULL REFERENCES Vergi_Daireleri(vergi_dairesi_id),
    ana_sektor_id SMALLINT REFERENCES Sektorler(sektor_id),
    mersis_no CHAR(16) UNIQUE,
    unvan VARCHAR(200) NOT NULL,
    kisa_ad VARCHAR(60),
    e_fatura_mukellefi_mi BOOLEAN NOT NULL DEFAULT FALSE,
    platform_kullanicisi_mi BOOLEAN NOT NULL DEFAULT FALSE,
    aktif_mi BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT chk_isletmeler_vergi_no CHECK (vergi_no ~ '^[0-9]{10,11}$')
);
