-- Tablo 18: Kullanicilar
-- Modül: M3 Kullanıcı ve yetki (RBAC) | Sahibi: Zekeriya
-- Tanım: docs/veri_sozlugu/M03_*.md dosyasında "18 · Kullanicilar" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Kullanicilar (
    kullanici_id SERIAL PRIMARY KEY,
    isletme_id INT NOT NULL REFERENCES Isletmeler(isletme_id),
    kullanici_adi VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(120) NOT NULL UNIQUE,
    sifre_hash VARCHAR(255) NOT NULL,
    ad VARCHAR(60) NOT NULL,
    soyad VARCHAR(60) NOT NULL,
    aktif_mi BOOLEAN NOT NULL DEFAULT TRUE,
    son_giris TIMESTAMPTZ
);
