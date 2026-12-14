-- Tablo 16: Yetkiler
-- Modül: M3 Kullanıcı ve yetki (RBAC) | Sahibi: Zekeriya
-- Tanım: docs/veri_sozlugu/M03_*.md dosyasında "16 · Yetkiler" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Yetkiler (
    yetki_id SERIAL PRIMARY KEY,
    modul VARCHAR(30) NOT NULL,
    kod VARCHAR(60) NOT NULL UNIQUE,
    ad VARCHAR(100) NOT NULL
);
