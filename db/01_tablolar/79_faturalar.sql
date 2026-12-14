-- Tablo 79: Faturalar
-- Modül: M12 Fatura ve iade | Sahibi: Emin
-- Tanım: docs/veri_sozlugu/M12_*.md dosyasında "79 · Faturalar" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Faturalar (
    fatura_id SERIAL PRIMARY KEY,
    fatura_no VARCHAR(30) NOT NULL UNIQUE,
    ettn UUID UNIQUE,
    fatura_tipi VARCHAR(12) NOT NULL,
    senaryo VARCHAR(10) NOT NULL,
    duzenleyen_isletme_id INT NOT NULL REFERENCES Isletmeler(isletme_id),
    alici_isletme_id INT NOT NULL REFERENCES Isletmeler(isletme_id),
    fatura_adres_id INT NOT NULL,
    para_birimi_id SMALLINT NOT NULL REFERENCES Para_Birimleri(para_birimi_id),
    kur_degeri NUMERIC(12,4) NOT NULL DEFAULT 1,
    kesim_tarihi DATE NOT NULL,
    vade_tarihi DATE NOT NULL,
    genel_toplam NUMERIC(15,2) NOT NULL DEFAULT 0,
    durum VARCHAR(10) NOT NULL DEFAULT 'TASLAK',
    CONSTRAINT chk_faturalar_tip CHECK (fatura_tipi IN ('SATIS', 'IADE', 'FIYAT_FARKI', 'KUR_FARKI')),
    CONSTRAINT chk_faturalar_senaryo CHECK (senaryo IN ('TEMEL', 'TICARI', 'E_ARSIV', 'IHRACAT')),
    CONSTRAINT chk_faturalar_kur CHECK (kur_degeri > 0),
    CONSTRAINT chk_faturalar_durum CHECK (durum IN ('TASLAK', 'ONAYLANDI', 'IPTAL')),
    CONSTRAINT chk_faturalar_vade CHECK (vade_tarihi >= kesim_tarihi),
    CONSTRAINT chk_faturalar_taraflar CHECK (duzenleyen_isletme_id <> alici_isletme_id),
    CONSTRAINT fk_faturalar_alici_adres FOREIGN KEY (fatura_adres_id, alici_isletme_id)
        REFERENCES Adresler(adres_id, isletme_id)
);