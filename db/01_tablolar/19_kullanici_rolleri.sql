-- Tablo 19: Kullanici_Rolleri
-- Modül: M3 Kullanıcı ve yetki (RBAC) | Sahibi: Zekeriya
-- Tanım: docs/veri_sozlugu/M03_*.md dosyasında "19 · Kullanici_Rolleri" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Kullanici_Rolleri (
    kullanici_id INT NOT NULL REFERENCES Kullanicilar(kullanici_id),
    rol_id SMALLINT NOT NULL REFERENCES Roller(rol_id),
    atayan_id INT REFERENCES Kullanicilar(kullanici_id),
    atanma_tarihi TIMESTAMPTZ NOT NULL DEFAULT now(),
    PRIMARY KEY (kullanici_id, rol_id)
);
