-- Tablo 46: Garanti_Servis_Kayitlari
-- Modül: M6 Depo yapısı ve envanter | Sahibi: Bugra
-- Tanım: docs/veri_sozlugu/M06_*.md dosyasında "46 · Garanti_Servis_Kayitlari" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Garanti_Servis_Kayitlari (
    servis_id SERIAL PRIMARY KEY,
    seri_id INT NOT NULL REFERENCES Seri_Numaralari(seri_id),
    basvuran_isletme_id INT NOT NULL REFERENCES Isletmeler(isletme_id),
    kayit_no VARCHAR(30) NOT NULL UNIQUE,
    bildirim_tarihi TIMESTAMPTZ NOT NULL DEFAULT now(),
    ariza_tanimi TEXT NOT NULL,
    garanti_kapsaminda_mi BOOLEAN NOT NULL,
    servis_ucreti NUMERIC(12,2) NOT NULL DEFAULT 0,
    durum VARCHAR(10) NOT NULL,
    CONSTRAINT chk_garanti_servis_ucret CHECK (servis_ucreti >= 0),
    CONSTRAINT chk_garanti_servis_durum CHECK (durum IN ('ACIK', 'ONARIMDA', 'TAMAMLANDI', 'RED'))
);
