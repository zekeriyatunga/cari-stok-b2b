-- Tablo 24: Vergi_Oran_Donemleri
-- Modül: M4 Ürün kataloğu | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/M04_*.md dosyasında "24 · Vergi_Oran_Donemleri" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Vergi_Oran_Donemleri (
    donem_id SERIAL PRIMARY KEY,
    vergi_id SMALLINT NOT NULL REFERENCES Vergi_Tanimlari(vergi_id),
    oran_yuzde NUMERIC(5,2) NOT NULL,
    baslangic DATE NOT NULL,
    bitis DATE,
    CONSTRAINT chk_vergi_oran_donemleri_oran CHECK (oran_yuzde >= 0 AND oran_yuzde <= 100),
    CONSTRAINT chk_vergi_oran_donemleri_tarih CHECK (bitis IS NULL OR bitis >= baslangic),
    CONSTRAINT ex_vergi_oran_donemleri_cakisma EXCLUDE USING gist (vergi_id WITH =, daterange(baslangic, bitis, '[]') WITH &&)
);
