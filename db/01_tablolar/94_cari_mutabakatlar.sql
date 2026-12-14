-- Tablo 94: Cari_Mutabakatlar
-- Modül: M13 Finans ve cari | Sahibi: Emin
-- Tanım: docs/veri_sozlugu/M13_*.md dosyasında "94 · Cari_Mutabakatlar" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Cari_Mutabakatlar (
    mutabakat_id SERIAL PRIMARY KEY,
    alacakli_isletme_id INT NOT NULL REFERENCES Isletmeler(isletme_id),
    borclu_isletme_id INT NOT NULL REFERENCES Isletmeler(isletme_id),
    donem_yil SMALLINT NOT NULL,
    donem_ay SMALLINT NOT NULL,
    tip VARCHAR(5) NOT NULL,
    karsi_taraf_bakiyesi NUMERIC(16,2) NOT NULL,
    karsi_taraf_belge_adedi INT,
    durum VARCHAR(10) NOT NULL,
    CONSTRAINT chk_cari_mutabakat_ay CHECK (donem_ay BETWEEN 1 AND 12),
    CONSTRAINT chk_cari_mutabakat_tip CHECK (tip IN ('CARI', 'BA', 'BS')),
    CONSTRAINT chk_cari_mutabakat_belge_adedi CHECK (karsi_taraf_belge_adedi >= 0),
    CONSTRAINT chk_cari_mutabakat_durum CHECK (durum IN ('BEKLIYOR', 'MUTABIK', 'ITIRAZ')),
    CONSTRAINT uq_cari_mutabakat_donem UNIQUE (alacakli_isletme_id, borclu_isletme_id, donem_yil, donem_ay, tip),
    CONSTRAINT chk_cari_mutabakat_farkli_taraf CHECK (alacakli_isletme_id <> borclu_isletme_id)
);