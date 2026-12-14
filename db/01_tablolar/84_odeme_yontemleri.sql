-- Tablo 84: Odeme_Yontemleri
-- Modül: M13 Finans ve cari | Sahibi: Emin
-- Tanım: docs/veri_sozlugu/M13_*.md dosyasında "84 · Odeme_Yontemleri" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Odeme_Yontemleri (
    yontem_id SMALLSERIAL PRIMARY KEY,
    -- Her yöntemin kısa kodu benzersizdir (HAVALE_EFT, NAKIT, CEK ...)
    kod VARCHAR(20) NOT NULL UNIQUE,
    ad VARCHAR(60) NOT NULL,
    -- Çek ve senet gibi yöntemlerde ödemeye bağlı bir evrak gerekir
    cek_senet_gerektirir_mi BOOLEAN NOT NULL DEFAULT FALSE,
    -- Paranın hesaba geçiş süresi (gün); negatif olamaz
    valor_gun SMALLINT NOT NULL DEFAULT 0,
    CONSTRAINT chk_odeme_yontemleri_valor CHECK (valor_gun >= 0)
);
