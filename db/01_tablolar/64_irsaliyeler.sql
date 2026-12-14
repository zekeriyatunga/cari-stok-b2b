-- Tablo 64: Irsaliyeler
-- Modül: M9 Lojistik ve irsaliye | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/M09_*.md dosyasında "64 · Irsaliyeler" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Irsaliyeler (
    irsaliye_id SERIAL PRIMARY KEY,
    irsaliye_no VARCHAR(30) NOT NULL UNIQUE,
    ettn UUID UNIQUE,
    irsaliye_tipi VARCHAR(5) NOT NULL,
    gonderen_isletme_id INT NOT NULL REFERENCES Isletmeler(isletme_id),
    alici_isletme_id INT NOT NULL REFERENCES Isletmeler(isletme_id),
    teslimat_adres_id INT NOT NULL,
    sevkiyat_id INT REFERENCES Sevkiyatlar(sevkiyat_id),
    sevk_tarihi TIMESTAMPTZ NOT NULL,
    durum VARCHAR(10) NOT NULL,
    CONSTRAINT chk_irsaliyeler_tip CHECK (irsaliye_tipi IN ('SEVK', 'IADE')),
    CONSTRAINT chk_irsaliyeler_durum CHECK (durum IN ('TASLAK', 'ONAYLANDI', 'IPTAL')),
    CONSTRAINT chk_irsaliyeler_gonderen_alici CHECK (gonderen_isletme_id <> alici_isletme_id),
    CONSTRAINT fk_irsaliyeler_teslimat_adres FOREIGN KEY (teslimat_adres_id, alici_isletme_id)
        REFERENCES Adresler(adres_id, isletme_id)
);
