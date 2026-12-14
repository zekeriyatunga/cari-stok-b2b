-- Tablo 93: Cari_Risk_Limitleri
-- Modül: M13 Finans ve cari | Sahibi: Emin
-- Tanım: docs/veri_sozlugu/M13_*.md dosyasında "93 · Cari_Risk_Limitleri" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Cari_Risk_Limitleri (
    risk_id SERIAL PRIMARY KEY,
    alacakli_isletme_id INT NOT NULL REFERENCES Isletmeler(isletme_id),
    borclu_isletme_id INT NOT NULL REFERENCES Isletmeler(isletme_id),
    para_birimi_id SMALLINT NOT NULL REFERENCES Para_Birimleri(para_birimi_id),
    acik_hesap_limiti NUMERIC(16,2) NOT NULL DEFAULT 0,
    cek_senet_limiti NUMERIC(16,2) NOT NULL DEFAULT 0,
    toplam_limit NUMERIC(16,2) GENERATED ALWAYS AS (acik_hesap_limiti + cek_senet_limiti) STORED,
    siparis_engelle_mi BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT chk_cari_risk_acik_hesap CHECK (acik_hesap_limiti >= 0),
    CONSTRAINT chk_cari_risk_cek_senet CHECK (cek_senet_limiti >= 0),
    CONSTRAINT uq_cari_risk_taraflar UNIQUE (alacakli_isletme_id, borclu_isletme_id),
    CONSTRAINT chk_cari_risk_farkli_taraf CHECK (alacakli_isletme_id <> borclu_isletme_id)
);