-- Tablo 15: Roller
-- Modül: M3 Kullanıcı ve yetki (RBAC) | Sahibi: Zekeriya
-- Tanım: docs/veri_sozlugu/M03_*.md dosyasında "15 · Roller" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Roller (
    rol_id SMALLSERIAL PRIMARY KEY,
    kod VARCHAR(30) NOT NULL UNIQUE,
    ad VARCHAR(60) NOT NULL
);
