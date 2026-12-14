-- Fonksiyon: fn_birim_cevir(urun, birim, miktar)
-- Modül: M4 Ürün kataloğu | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/00_nesneler.md dosyasında "fn_birim_cevir"
-- Gereksinim: 22, 25 ve 26 numaralı tablolar.
--
-- Verilen birimdeki miktarı ürünün temel birimine çevirir. Birim zaten temel birimse miktar aynen döner,
-- değilse Urun_Birim_Donusumleri'ndeki çarpanla çarpılır. Ürün için o birimin dönüşümü yoksa hata verir.

CREATE OR REPLACE FUNCTION fn_birim_cevir(p_urun_id INT, p_birim_id INT, p_miktar NUMERIC)
RETURNS NUMERIC
LANGUAGE plpgsql
STABLE
AS $$
DECLARE
    v_temel_birim_id SMALLINT;
    v_carpan NUMERIC(12,4);
BEGIN
    SELECT temel_birim_id INTO v_temel_birim_id
      FROM Urunler
     WHERE urun_id = p_urun_id;

    IF v_temel_birim_id IS NULL THEN
        RAISE EXCEPTION 'Ürün bulunamadı (urun_id=%)', p_urun_id;
    END IF;

    IF p_birim_id = v_temel_birim_id THEN
        RETURN p_miktar;
    END IF;

    SELECT carpan INTO v_carpan
      FROM Urun_Birim_Donusumleri
     WHERE urun_id = p_urun_id
       AND birim_id = p_birim_id;

    IF v_carpan IS NULL THEN
        RAISE EXCEPTION 'Ürün % için birim % dönüşümü tanımlı değil', p_urun_id, p_birim_id;
    END IF;

    RETURN p_miktar * v_carpan;
END;
$$;
