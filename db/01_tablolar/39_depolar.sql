-- Tablo 39: Depolar
-- Modül: M6 Depo yapısı ve envanter | Sahibi: Bugra
-- Tanım: docs/veri_sozlugu/M06_*.md dosyasında "39 · Depolar" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Depolar (
    depo_id SERIAL PRIMARY KEY,
    sube_id INT NOT NULL REFERENCES Isletme_Subeleri(sube_id),
    kod VARCHAR(30) NOT NULL UNIQUE,
    ad VARCHAR(100) NOT NULL,
    depo_tipi VARCHAR(12) NOT NULL,
    min_sicaklik_c NUMERIC(5,2),
    max_sicaklik_c NUMERIC(5,2),
    CONSTRAINT chk_depolar_tip CHECK (depo_tipi IN ('ANA', 'SUBE', 'SOGUK', 'KARANTINA', 'KONSINYE', 'HURDA')),
    CONSTRAINT chk_depolar_sicaklik CHECK (min_sicaklik_c IS NULL OR max_sicaklik_c IS NULL OR min_sicaklik_c < max_sicaklik_c)
);
