-- Tablo 55: Siparis_Durumlari
-- Modül: M8 Sipariş ve rezervasyon | Sahibi: Zekeriya
-- Tanım: docs/veri_sozlugu/M08_*.md dosyasında "55 · Siparis_Durumlari" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Siparis_Durumlari (
    durum_id SMALLSERIAL PRIMARY KEY,
    kod VARCHAR(20) NOT NULL UNIQUE,
    ad VARCHAR(60) NOT NULL,
    sira_no SMALLINT NOT NULL UNIQUE,
    stok_rezerve_eder_mi BOOLEAN NOT NULL DEFAULT FALSE,
    iptal_edilebilir_mi BOOLEAN NOT NULL DEFAULT TRUE
);
