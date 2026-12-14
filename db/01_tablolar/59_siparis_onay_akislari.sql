-- Tablo 59: Siparis_Onay_Akislari
-- Modül: M8 Sipariş ve rezervasyon | Sahibi: Zekeriya
-- Tanım: docs/veri_sozlugu/M08_*.md dosyasında "59 · Siparis_Onay_Akislari" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Siparis_Onay_Akislari (
    onay_id SERIAL PRIMARY KEY,
    siparis_id INT NOT NULL REFERENCES Siparisler(siparis_id),
    kademe SMALLINT NOT NULL,
    onaylayacak_rol_id SMALLINT NOT NULL REFERENCES Roller(rol_id),
    onaylayan_id INT REFERENCES Kullanicilar(kullanici_id),
    durum VARCHAR(10) NOT NULL DEFAULT 'BEKLIYOR',
    islem_tarihi TIMESTAMPTZ,
    red_nedeni VARCHAR(255),
    CONSTRAINT chk_siparis_onay_kademe CHECK (kademe > 0),
    CONSTRAINT chk_siparis_onay_durum CHECK (durum IN ('BEKLIYOR', 'ONAY', 'RED')),
    CONSTRAINT uq_siparis_onay_siparis_kademe UNIQUE (siparis_id, kademe),
    -- Bekleyen kayıtta onaylayan boş, karar verilmiş kayıtta dolu olmak zorunda
    CONSTRAINT chk_siparis_onay_onaylayan CHECK ((durum = 'BEKLIYOR') = (onaylayan_id IS NULL))
);
