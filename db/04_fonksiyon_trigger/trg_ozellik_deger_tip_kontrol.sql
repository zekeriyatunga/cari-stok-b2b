-- Tetikleyici: trg_ozellik_deger_tip_kontrol
-- Modül: M4 Ürün kataloğu | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/00_nesneler.md dosyasında "trg_ozellik_deger_tip_kontrol"
-- Gereksinim: 20, 25, 28, 29 ve 30 numaralı tablolar.
--
-- Varyant_Ozellik_Degerleri BEFORE INSERT/UPDATE: dolu olan değer sütunu özelliğin veri_tipi ile aynı olmalı
-- (METIN → deger_metin, SAYI → deger_sayi, TARIH → deger_tarih, MANTIKSAL → deger_mantiksal). Ayrıca özellik,
-- varyantın ürününün kategorisine ya da onun üst kategorilerinden birine tanımlı olmalı.
-- BEFORE DELETE: zorunlu bir özelliğin değeri silinemez. UPDATE ile satırın varyantı veya özelliği de
-- değiştirilemez (aynı etkiyi silme yoluyla yaratmasın), yalnız değer sütunları güncellenir. Varyant eklenirken zorunlu özelliklerin hepsinin
-- girilmesi ürün ekleme ekranında (Tur 5) tamamlanacak.

CREATE OR REPLACE FUNCTION fn_ozellik_deger_tip_kontrol()
RETURNS trigger
LANGUAGE plpgsql
AS $$
DECLARE
    v_veri_tipi VARCHAR(10);
    v_ozellik_kategori_id INT;
    v_zorunlu BOOLEAN;
    v_dolu_sutun VARCHAR(10);
    v_kategori_uyumlu BOOLEAN;
BEGIN
    IF TG_OP = 'DELETE' THEN
        SELECT zorunlu_mu INTO v_zorunlu
          FROM Ozellik_Tanimlari
         WHERE ozellik_id = OLD.ozellik_id;

        IF v_zorunlu THEN
            RAISE EXCEPTION 'Zorunlu özelliğin (ozellik_id=%) değeri silinemez', OLD.ozellik_id
                USING ERRCODE = 'check_violation';
        END IF;
        RETURN OLD;
    END IF;

    IF TG_OP = 'UPDATE' AND (NEW.varyant_id <> OLD.varyant_id OR NEW.ozellik_id <> OLD.ozellik_id) THEN
        RAISE EXCEPTION 'Özellik değerinin varyantı veya özelliği değiştirilemez, satırı silip yeniden ekleyin'
            USING ERRCODE = 'check_violation';
    END IF;

    SELECT veri_tipi, kategori_id INTO v_veri_tipi, v_ozellik_kategori_id
      FROM Ozellik_Tanimlari
     WHERE ozellik_id = NEW.ozellik_id;

    IF v_veri_tipi IS NULL OR NOT EXISTS (SELECT 1 FROM Urun_Varyantlari WHERE varyant_id = NEW.varyant_id) THEN
        RETURN NEW;
    END IF;

    v_dolu_sutun := CASE
        WHEN NEW.deger_metin IS NOT NULL THEN 'METIN'
        WHEN NEW.deger_sayi IS NOT NULL THEN 'SAYI'
        WHEN NEW.deger_tarih IS NOT NULL THEN 'TARIH'
        WHEN NEW.deger_mantiksal IS NOT NULL THEN 'MANTIKSAL'
    END;

    IF v_dolu_sutun IS DISTINCT FROM v_veri_tipi THEN
        RAISE EXCEPTION 'Özellik % tipi % ama % değeri girildi', NEW.ozellik_id, v_veri_tipi, COALESCE(v_dolu_sutun, 'hiçbir')
            USING ERRCODE = 'check_violation';
    END IF;

    WITH RECURSIVE kategori_zinciri AS (
        SELECT k.kategori_id, k.ust_kategori_id
          FROM Kategoriler k
          JOIN Urunler u ON u.kategori_id = k.kategori_id
          JOIN Urun_Varyantlari v ON v.urun_id = u.urun_id
         WHERE v.varyant_id = NEW.varyant_id
        UNION
        SELECT k.kategori_id, k.ust_kategori_id
          FROM Kategoriler k
          JOIN kategori_zinciri z ON k.kategori_id = z.ust_kategori_id
    )
    SELECT EXISTS (SELECT 1 FROM kategori_zinciri WHERE kategori_id = v_ozellik_kategori_id) INTO v_kategori_uyumlu;

    IF NOT v_kategori_uyumlu THEN
        RAISE EXCEPTION 'Özellik % varyantın (varyant_id=%) ürün kategorisine tanımlı değil', NEW.ozellik_id, NEW.varyant_id
            USING ERRCODE = 'check_violation';
    END IF;

    RETURN NEW;
END;
$$;

CREATE TRIGGER trg_ozellik_deger_tip_kontrol
BEFORE INSERT OR UPDATE OR DELETE ON Varyant_Ozellik_Degerleri
FOR EACH ROW
EXECUTE FUNCTION fn_ozellik_deger_tip_kontrol();
