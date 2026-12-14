-- Tetikleyici: trg_kategori_dongu_engel
-- Modül: M4 Ürün kataloğu | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/00_nesneler.md dosyasında "trg_kategori_dongu_engel"
-- Gereksinim: 20 numaralı tablo.
--
-- Kategoriler BEFORE INSERT/UPDATE. Yeni üst kategoriden başlayıp üst zincirini yukarı doğru
-- özyinelemeli sorguyla gezer; zincirde kaydın kendisi çıkarsa (A > B > C > A gibi) işlemi reddeder.
-- Tablodaki CHECK yalnızca "kendi kendisinin üstü" durumunu yakalar, daha uzun döngüleri bu tetikleyici engeller.
-- Zincirdeki satırların ust_kategori_id değerine de bakılır; böylece kimlikleri elle verilip tek INSERT ile
-- karşılıklı bağlanan iki kategori de yakalanır (ikinci satır işlenirken ilki henüz zincirin ucundadır).

CREATE OR REPLACE FUNCTION fn_kategori_dongu_engel()
RETURNS trigger
LANGUAGE plpgsql
AS $$
DECLARE
    v_dongu_var BOOLEAN;
BEGIN
    IF NEW.ust_kategori_id IS NULL THEN
        RETURN NEW;
    END IF;

    WITH RECURSIVE ust_zincir AS (
        SELECT kategori_id, ust_kategori_id
          FROM Kategoriler
         WHERE kategori_id = NEW.ust_kategori_id
        UNION
        SELECT k.kategori_id, k.ust_kategori_id
          FROM Kategoriler k
          JOIN ust_zincir z ON k.kategori_id = z.ust_kategori_id
    )
    SELECT EXISTS (SELECT 1 FROM ust_zincir WHERE NEW.kategori_id IN (kategori_id, ust_kategori_id)) INTO v_dongu_var;

    IF v_dongu_var THEN
        RAISE EXCEPTION 'Kategori döngüsü: % kategorisi kendi alt dalındaki bir kategoriye (kategori_id=%) bağlanamaz',
            NEW.kod, NEW.ust_kategori_id
            USING ERRCODE = 'check_violation';
    END IF;

    RETURN NEW;
END;
$$;

CREATE TRIGGER trg_kategori_dongu_engel
BEFORE INSERT OR UPDATE ON Kategoriler
FOR EACH ROW
EXECUTE FUNCTION fn_kategori_dongu_engel();
