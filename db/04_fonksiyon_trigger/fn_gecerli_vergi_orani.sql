-- Fonksiyon: fn_gecerli_vergi_orani(vergi, tarih)
-- Modül: M4 Ürün kataloğu | Sahibi: Yoldas
-- Tanım: docs/veri_sozlugu/00_nesneler.md dosyasında "fn_gecerli_vergi_orani"
-- Gereksinim: 23 ve 24 numaralı tablolar.
--
-- Verilen tarihte yürürlükte olan oranı döndürür (bitiş boşsa dönem süresizdir).
-- Tarih verilmezse bugün alınır. O tarihte dönem yoksa NULL döner.
-- EXCLUDE kısıtı sayesinde aynı vergi için en fazla bir dönem eşleşir.

CREATE OR REPLACE FUNCTION fn_gecerli_vergi_orani(p_vergi_id INT, p_tarih DATE DEFAULT CURRENT_DATE)
RETURNS NUMERIC
LANGUAGE sql
STABLE
AS $$
    SELECT oran_yuzde
      FROM Vergi_Oran_Donemleri
     WHERE vergi_id = p_vergi_id
       AND baslangic <= p_tarih
       AND (bitis IS NULL OR bitis >= p_tarih)
     LIMIT 1;
$$;
