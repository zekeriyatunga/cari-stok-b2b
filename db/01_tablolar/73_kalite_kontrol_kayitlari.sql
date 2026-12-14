-- Tablo 73: Kalite_Kontrol_Kayitlari
-- Modül: M10 Üretim ve kalite | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/M10_*.md dosyasında "73 · Kalite_Kontrol_Kayitlari" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Kalite_Kontrol_Kayitlari (
    kontrol_id SERIAL PRIMARY KEY,
    lot_id INT NOT NULL REFERENCES Parti_Lotlar(lot_id),
    kriter_id INT NOT NULL REFERENCES Kalite_Kontrol_Kriterleri(kriter_id),
    uzman_id INT NOT NULL REFERENCES Kullanicilar(kullanici_id),
    olculen_deger NUMERIC(12,4),
    uygun_mu BOOLEAN NOT NULL,
    kontrol_tarihi TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT uq_kalite_kontrol_kayitlari_lot_kriter UNIQUE (lot_id, kriter_id)
);
