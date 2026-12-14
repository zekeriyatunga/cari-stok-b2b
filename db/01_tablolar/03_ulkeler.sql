-- Tablo 03: Ulkeler
-- Modül: M1 Referans veriler | Sahibi: Emin
-- Tanım: docs/veri_sozlugu/M01_*.md dosyasında "03 · Ulkeler" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Ulkeler (
    ulke_id SMALLSERIAL PRIMARY KEY,
    -- İki harfli ISO ülke kodu (TR, US) benzersizdir
    iso_kodu CHAR(2) NOT NULL UNIQUE,
    ad VARCHAR(80) NOT NULL,
    -- Ülkenin varsayılan para birimi; bilinmiyorsa boş bırakılabilir (NOT NULL yok)
    varsayilan_pb_id SMALLINT REFERENCES Para_Birimleri(para_birimi_id)
);
