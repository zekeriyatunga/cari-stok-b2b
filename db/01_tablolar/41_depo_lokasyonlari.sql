-- Tablo 41: Depo_Lokasyonlari
-- Modül: M6 Depo yapısı ve envanter | Sahibi: Bugra
-- Tanım: docs/veri_sozlugu/M06_*.md dosyasında "41 · Depo_Lokasyonlari" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Depo_Lokasyonlari (
    lokasyon_id SERIAL PRIMARY KEY,
    bolge_id INT NOT NULL REFERENCES Depo_Bolgeleri(bolge_id),
    koridor VARCHAR(5) NOT NULL,
    raf VARCHAR(5) NOT NULL,
    kat VARCHAR(5) NOT NULL,
    goz VARCHAR(5) NOT NULL,
    barkod VARCHAR(40) NOT NULL UNIQUE,
    aktif_mi BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT uq_depo_lokasyonlari_adres UNIQUE (bolge_id, koridor, raf, kat, goz)
);
