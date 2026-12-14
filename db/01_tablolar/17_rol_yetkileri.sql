-- Tablo 17: Rol_Yetkileri
-- Modül: M3 Kullanıcı ve yetki (RBAC) | Sahibi: Zekeriya
-- Tanım: docs/veri_sozlugu/M03_*.md dosyasında "17 · Rol_Yetkileri" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Rol_Yetkileri (
    rol_id SMALLINT NOT NULL REFERENCES Roller(rol_id),
    yetki_id INT NOT NULL REFERENCES Yetkiler(yetki_id),
    PRIMARY KEY (rol_id, yetki_id)
);
