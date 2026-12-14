-- Tetikleyici: trg_kalite_sonuc_lot
-- Modül: M10 Üretim ve kalite | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/00_nesneler.md dosyasında "trg_kalite_sonuc_lot"
-- Gereksinim: 20, 25, 28, 44, 72 ve 73 numaralı tablolar.
--
-- Kalite_Kontrol_Kayitlari AFTER INSERT / AFTER UPDATE OF uygun_mu (sonuç sonradan düzeltilince de çalışır).
-- Kritik olmayan kriterin sonucu lotun durumunu değiştirmez; tetikleyici bu durumda hiçbir şey yapmaz.
-- Kritik bir kriterde uygun_mu = FALSE ise lot RED olur ve RED kalır.
-- Lot KARANTINA'daysa ve ürün kategorisi zincirindeki tüm kritik kriterler için uygun kayıt varsa lot ONAYLI olur.
-- Kritik kriteri olmayan kategorideki lot kendiliğinden onaylanmaz, elle onaylanır.
-- Aynı lota aynı anda girilen sonuçlar birbirini görsün diye lot satırı önce FOR NO KEY UPDATE ile kilitlenir.

CREATE OR REPLACE FUNCTION fn_kalite_sonuc_lot()
RETURNS trigger
LANGUAGE plpgsql
AS $$
DECLARE
    v_kritik BOOLEAN;
    v_eksik_kritik INT;
BEGIN
    SELECT kritik_mi INTO v_kritik
      FROM Kalite_Kontrol_Kriterleri
     WHERE kriter_id = NEW.kriter_id;

    IF NOT v_kritik THEN
        RETURN NULL;
    END IF;

    PERFORM 1 FROM Parti_Lotlar WHERE lot_id = NEW.lot_id FOR NO KEY UPDATE;

    IF NOT NEW.uygun_mu THEN
        UPDATE Parti_Lotlar SET kalite_durumu = 'RED' WHERE lot_id = NEW.lot_id;
        RETURN NULL;
    END IF;

    WITH RECURSIVE kategori_zinciri AS (
        SELECT k.kategori_id, k.ust_kategori_id
          FROM Kategoriler k
          JOIN Urunler u ON u.kategori_id = k.kategori_id
          JOIN Urun_Varyantlari v ON v.urun_id = u.urun_id
          JOIN Parti_Lotlar l ON l.varyant_id = v.varyant_id
         WHERE l.lot_id = NEW.lot_id
        UNION
        SELECT k.kategori_id, k.ust_kategori_id
          FROM Kategoriler k
          JOIN kategori_zinciri z ON k.kategori_id = z.ust_kategori_id
    )
    SELECT COUNT(*) INTO v_eksik_kritik
      FROM Kalite_Kontrol_Kriterleri kr
     WHERE kr.kritik_mi
       AND kr.kategori_id IN (SELECT kategori_id FROM kategori_zinciri)
       AND NOT EXISTS (
           SELECT 1
             FROM Kalite_Kontrol_Kayitlari kk
            WHERE kk.lot_id = NEW.lot_id
              AND kk.kriter_id = kr.kriter_id
              AND kk.uygun_mu
       );

    IF v_eksik_kritik = 0 THEN
        UPDATE Parti_Lotlar SET kalite_durumu = 'ONAYLI'
         WHERE lot_id = NEW.lot_id AND kalite_durumu = 'KARANTINA';
    END IF;

    RETURN NULL;
END;
$$;

CREATE TRIGGER trg_kalite_sonuc_lot
AFTER INSERT OR UPDATE OF uygun_mu ON Kalite_Kontrol_Kayitlari
FOR EACH ROW
EXECUTE FUNCTION fn_kalite_sonuc_lot();
