-- Tablo 32: Urun_Fiyat_Gecmisi
-- Modül: M4 Ürün kataloğu | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/M04_*.md dosyasında "32 · Urun_Fiyat_Gecmisi" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Urun_Fiyat_Gecmisi (
    gecmis_id BIGSERIAL PRIMARY KEY,
    varyant_id INT NOT NULL REFERENCES Urun_Varyantlari(varyant_id),
    eski_fiyat NUMERIC(15,2) NOT NULL,
    yeni_fiyat NUMERIC(15,2) NOT NULL,
    degistiren_id INT REFERENCES Kullanicilar(kullanici_id),
    degisim_tarihi TIMESTAMPTZ NOT NULL DEFAULT now()
);
