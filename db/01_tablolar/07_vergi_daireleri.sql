-- Tablo 07: Vergi_Daireleri
-- Modül: M1 Referans veriler | Sahibi: Emin
-- Tanım: docs/veri_sozlugu/M01_*.md dosyasında "07 · Vergi_Daireleri" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Vergi_Daireleri (
    vergi_dairesi_id SERIAL PRIMARY KEY,
    -- Vergi dairesinin bağlı olduğu il
    il_id INT NOT NULL REFERENCES Iller(il_id),
    -- Daire kodu benzersizdir
    daire_kodu VARCHAR(10) NOT NULL UNIQUE,
    ad VARCHAR(100) NOT NULL
);
