-- Tetikleyici: trg_recete_bilesen_kontrol
-- Modül: M10 Üretim ve kalite | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/00_nesneler.md dosyasında "trg_recete_bilesen_kontrol"
-- Gereksinim: 69 ve 70 numaralı tablolar.
--
-- Recete_Bilesenleri BEFORE INSERT/UPDATE: bileşen varyantı, reçetenin ürettiği mamul varyantıyla aynı olamaz.
-- Mamul bilgisi Receteler tablosunda durduğu için bu kural CHECK ile yazılamaz, tetikleyici bakar.

CREATE OR REPLACE FUNCTION fn_recete_bilesen_kontrol()
RETURNS trigger
LANGUAGE plpgsql
AS $$
DECLARE
    v_mamul_varyant_id INT;
BEGIN
    SELECT mamul_varyant_id INTO v_mamul_varyant_id
      FROM Receteler
     WHERE recete_id = NEW.recete_id;

    IF v_mamul_varyant_id = NEW.bilesen_varyant_id THEN
        RAISE EXCEPTION 'Reçete % için bileşen, reçetenin mamulü (varyant_id=%) olamaz', NEW.recete_id, NEW.bilesen_varyant_id
            USING ERRCODE = 'check_violation';
    END IF;

    RETURN NEW;
END;
$$;

CREATE TRIGGER trg_recete_bilesen_kontrol
BEFORE INSERT OR UPDATE ON Recete_Bilesenleri
FOR EACH ROW
EXECUTE FUNCTION fn_recete_bilesen_kontrol();
