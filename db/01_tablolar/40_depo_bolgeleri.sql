-- Tablo 40: Depo_Bolgeleri
-- Modül: M6 Depo yapısı ve envanter | Sahibi: Bugra
-- Tanım: docs/veri_sozlugu/M06_*.md dosyasında "40 · Depo_Bolgeleri" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Depo_Bolgeleri (
    bolge_id SERIAL PRIMARY KEY,
    depo_id INT NOT NULL REFERENCES Depolar(depo_id),
    kod VARCHAR(20) NOT NULL,
    bolge_tipi VARCHAR(12) NOT NULL,
    CONSTRAINT chk_depo_bolgeleri_tip CHECK (bolge_tipi IN ('MAL_KABUL', 'RAF', 'TOPLAMA', 'SOGUK', 'TEHLIKELI', 'SEVK')),
    CONSTRAINT uq_depo_bolgeleri_depo_kod UNIQUE (depo_id, kod)
);
