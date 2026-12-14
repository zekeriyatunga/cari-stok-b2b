-- Tablo 96: Bildirimler
-- Modül: M14 Denetim ve bildirim | Sahibi: Bugra
-- Tanım: docs/veri_sozlugu/M14_*.md dosyasında "96 · Bildirimler" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Bildirimler (
    bildirim_id BIGSERIAL PRIMARY KEY,
    hedef_isletme_id INT NOT NULL REFERENCES Isletmeler(isletme_id),
    hedef_kullanici_id INT REFERENCES Kullanicilar(kullanici_id),
    tip VARCHAR(15) NOT NULL,
    oncelik VARCHAR(6) NOT NULL DEFAULT 'NORMAL',
    mesaj VARCHAR(500) NOT NULL,
    kaynak_tablo VARCHAR(60),
    kaynak_kayit_id BIGINT,
    okundu_mu BOOLEAN NOT NULL DEFAULT FALSE,
    olusturma_tarihi TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT chk_bildirimler_tip CHECK (tip IN ('KRITIK_STOK', 'SKT', 'RISK_LIMIT', 'VADE', 'ONAY_BEKLIYOR')),
    CONSTRAINT chk_bildirimler_oncelik CHECK (oncelik IN ('DUSUK', 'NORMAL', 'YUKSEK'))
);
