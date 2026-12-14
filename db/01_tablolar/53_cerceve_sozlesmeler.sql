-- Tablo 53: Cerceve_Sozlesmeler
-- Modül: M7 Teklif ve sözleşme | Sahibi: Zekeriya
-- Tanım: docs/veri_sozlugu/M07_*.md dosyasında "53 · Cerceve_Sozlesmeler" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Cerceve_Sozlesmeler (
    sozlesme_id SERIAL PRIMARY KEY,
    satici_isletme_id INT NOT NULL REFERENCES Isletmeler(isletme_id),
    alici_isletme_id INT NOT NULL REFERENCES Isletmeler(isletme_id),
    para_birimi_id SMALLINT NOT NULL REFERENCES Para_Birimleri(para_birimi_id),
    sozlesme_no VARCHAR(30) NOT NULL UNIQUE,
    tip VARCHAR(12) NOT NULL,
    baslangic DATE NOT NULL,
    bitis DATE NOT NULL,
    odeme_vadesi_gun SMALLINT NOT NULL,
    durum VARCHAR(10) NOT NULL,
    CONSTRAINT chk_cerceve_sozlesmeler_tip CHECK (tip IN ('YILLIK', 'BAYILIK', 'KONSINYE', 'IHALE')),
    CONSTRAINT chk_cerceve_sozlesmeler_vade CHECK (odeme_vadesi_gun >= 0),
    CONSTRAINT chk_cerceve_sozlesmeler_durum CHECK (durum IN ('TASLAK', 'AKTIF', 'SONA_ERDI', 'FESIH')),
    CONSTRAINT chk_cerceve_sozlesmeler_tarih CHECK (bitis > baslangic),
    CONSTRAINT chk_cerceve_sozlesmeler_taraflar CHECK (satici_isletme_id <> alici_isletme_id)
);
