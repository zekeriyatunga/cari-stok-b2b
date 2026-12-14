-- Tablo 71: Uretim_Emirleri
-- Modül: M10 Üretim ve kalite | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/M10_*.md dosyasında "71 · Uretim_Emirleri" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Uretim_Emirleri (
    uretim_emri_id SERIAL PRIMARY KEY,
    recete_id INT NOT NULL REFERENCES Receteler(recete_id),
    uretim_lokasyon_id INT NOT NULL REFERENCES Depo_Lokasyonlari(lokasyon_id),
    emir_no VARCHAR(30) NOT NULL UNIQUE,
    planlanan_miktar NUMERIC(14,3) NOT NULL,
    sorumlu_id INT NOT NULL REFERENCES Kullanicilar(kullanici_id),
    durum VARCHAR(10) NOT NULL,
    baslangic TIMESTAMPTZ,
    bitis TIMESTAMPTZ,
    CONSTRAINT chk_uretim_emirleri_miktar CHECK (planlanan_miktar > 0),
    CONSTRAINT chk_uretim_emirleri_durum CHECK (durum IN ('PLANLANDI', 'BASLADI', 'TAMAMLANDI', 'IPTAL')),
    CONSTRAINT chk_uretim_emirleri_tarih CHECK (bitis IS NULL OR bitis >= baslangic)
);
