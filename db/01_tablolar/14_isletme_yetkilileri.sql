-- Tablo 14: Isletme_Yetkilileri
-- Modül: M2 İşletme, şube ve adres | Sahibi: Zekeriya
-- Tanım: docs/veri_sozlugu/M02_*.md dosyasında "14 · Isletme_Yetkilileri" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Isletme_Yetkilileri (
    yetkili_id SERIAL PRIMARY KEY,
    isletme_id INT NOT NULL REFERENCES Isletmeler(isletme_id),
    ad VARCHAR(60) NOT NULL,
    soyad VARCHAR(60) NOT NULL,
    departman VARCHAR(80),
    telefon VARCHAR(20) NOT NULL,
    email VARCHAR(120),
    imza_yetkilisi_mi BOOLEAN NOT NULL DEFAULT FALSE,
    birincil_mi BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE UNIQUE INDEX uq_isletme_yetkilileri_tek_birincil
    ON Isletme_Yetkilileri (isletme_id)
    WHERE birincil_mi;
