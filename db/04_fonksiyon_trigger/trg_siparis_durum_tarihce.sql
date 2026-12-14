-- Tetikleyici: trg_siparis_durum_tarihce
-- Modül: M8 Sipariş ve rezervasyon | Sahibi: Zekeriya
-- Tanım: docs/veri_sozlugu/00_nesneler.md dosyasında "trg_siparis_durum_tarihce"
-- Gereksinim: 56 ve 58 numaralı tablolar.
--
-- Siparişin durumu değişince eski ve yeni durumu Siparis_Durum_Tarihcesi'ne yazar.
-- Değişikliği yapan kişi app.kullanici_id oturum değişkeninden okunur; Flask bunu her istekte ayarlar.
-- pgAdmin'de elle denerken önce şunu çalıştır:  SET app.kullanici_id = '1';
-- Değişken boşsa işlem reddedilir: günlüğe yanlış kişi yazmaktansa değişikliği durdurmak daha doğrudur.

CREATE OR REPLACE FUNCTION fn_siparis_durum_tarihce()
RETURNS trigger
LANGUAGE plpgsql
-- Günlüğe kullanıcı rolleri doğrudan yazamayacak, yalnızca bu tetikleyici yazacak
SECURITY DEFINER
SET search_path = public, pg_temp
AS $$
DECLARE
    v_kullanici_id INT := NULLIF(current_setting('app.kullanici_id', true), '')::INT;
BEGIN
    IF v_kullanici_id IS NULL THEN
        RAISE EXCEPTION 'Sipariş durumu değiştirilemedi: app.kullanici_id ayarlanmamış'
            USING HINT = 'Önce SET app.kullanici_id = ''<kullanıcı kimliği>'' çalıştırın.';
    END IF;

    INSERT INTO Siparis_Durum_Tarihcesi (siparis_id, eski_durum_id, yeni_durum_id, kullanici_id)
    VALUES (NEW.siparis_id, OLD.durum_id, NEW.durum_id, v_kullanici_id);

    RETURN NULL;  -- AFTER tetikleyicide dönüş değeri kullanılmaz
END;
$$;

CREATE OR REPLACE TRIGGER trg_siparis_durum_tarihce
AFTER UPDATE OF durum_id ON Siparisler
FOR EACH ROW
-- Durum aynı değerle güncellenirse geçiş sayılmaz
WHEN (OLD.durum_id IS DISTINCT FROM NEW.durum_id)
EXECUTE FUNCTION fn_siparis_durum_tarihce();
