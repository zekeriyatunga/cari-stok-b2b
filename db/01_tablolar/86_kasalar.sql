-- Tablo 86: Kasalar
-- Modül: M13 Finans ve cari | Sahibi: Emin
-- Tanım: docs/veri_sozlugu/M13_*.md dosyasında "86 · Kasalar" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Kasalar (
    kasa_id SERIAL PRIMARY KEY,
    -- Kasa bir şubeye aittir; işletme şube üzerinden bulunur
    sube_id INT NOT NULL REFERENCES Isletme_Subeleri(sube_id),
    para_birimi_id SMALLINT NOT NULL REFERENCES Para_Birimleri(para_birimi_id),
    kod VARCHAR(20) NOT NULL UNIQUE,
    ad VARCHAR(80) NOT NULL,
    -- Kasadan sorumlu kullanıcı boş olabilir
    sorumlu_id INT REFERENCES Kullanicilar(kullanici_id)
);
