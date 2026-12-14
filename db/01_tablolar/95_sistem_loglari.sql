-- Tablo 95: Sistem_Loglari
-- Modül: M14 Denetim ve bildirim | Sahibi: Bugra
-- Tanım: docs/veri_sozlugu/M14_*.md dosyasında "95 · Sistem_Loglari" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Sistem_Loglari (
    log_id BIGSERIAL PRIMARY KEY,
    kullanici_id INT REFERENCES Kullanicilar(kullanici_id),
    tablo_adi VARCHAR(60) NOT NULL,
    kayit_id BIGINT NOT NULL,
    islem VARCHAR(6) NOT NULL,
    eski_veri JSONB,
    yeni_veri JSONB,
    islem_tarihi TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT chk_sistem_loglari_islem CHECK (islem IN ('INSERT', 'UPDATE', 'DELETE'))
);
