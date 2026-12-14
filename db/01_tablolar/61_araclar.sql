-- Tablo 61: Araclar
-- Modül: M9 Lojistik ve irsaliye | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/M09_*.md dosyasında "61 · Araclar" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Araclar (
    arac_id SERIAL PRIMARY KEY,
    sahip_isletme_id INT NOT NULL REFERENCES Isletmeler(isletme_id),
    plaka VARCHAR(12) NOT NULL UNIQUE,
    dorse_plaka VARCHAR(12),
    arac_tipi VARCHAR(10) NOT NULL,
    CONSTRAINT chk_araclar_tip CHECK (arac_tipi IN ('PANELVAN', 'KAMYON', 'TIR', 'FRIGO'))
);
