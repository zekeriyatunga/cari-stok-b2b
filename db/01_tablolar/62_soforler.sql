-- Tablo 62: Soforler
-- Modül: M9 Lojistik ve irsaliye | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/M09_*.md dosyasında "62 · Soforler" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Soforler (
    sofor_id SERIAL PRIMARY KEY,
    isletme_id INT NOT NULL REFERENCES Isletmeler(isletme_id),
    ad VARCHAR(60) NOT NULL,
    soyad VARCHAR(60) NOT NULL,
    tckn CHAR(11) NOT NULL UNIQUE,
    telefon VARCHAR(20),
    CONSTRAINT chk_soforler_tckn CHECK (tckn ~ '^[0-9]{11}$')
);
