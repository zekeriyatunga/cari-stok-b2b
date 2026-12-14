-- Prosedür: sp_tekliften_siparis_olustur(teklif)
-- Modül: M8 Sipariş ve rezervasyon | Sahibi: Zekeriya
-- Tanım: docs/veri_sozlugu/00_nesneler.md dosyasında "sp_tekliften_siparis_olustur"
-- Gereksinim: 12, 51, 52, 55, 56, 57 numaralı tablolar ve trg_belge_toplam.
--
-- KABUL edilmiş teklifi TASLAK siparişe ve kalemlerine çevirir, teklifin durumunu SIPARIS yapar.
-- Hepsi tek transaction'dadır: bir adım hata verirse hiçbiri kaydedilmez.
--
-- Çalıştırma:  SET app.kullanici_id = '1';
--              CALL sp_tekliften_siparis_olustur(2);   -- oluşan siparişin kimliğini döndürür
--
-- Sipariş numarası teklif kimliğinden üretilir (SIP-2026-T000002). Bir tekliften tek sipariş çıktığı için çakışmaz.
-- Teslimat adresi: alıcının SEVK, yoksa MERKEZ, yoksa ilk adresi. Fatura adresi: FATURA, yoksa MERKEZ, yoksa ilk adresi.
-- Sipariş TASLAK olduğu için adresler onaydan önce değiştirilebilir.

CREATE OR REPLACE PROCEDURE sp_tekliften_siparis_olustur(
    IN p_teklif_id INT,
    INOUT p_siparis_id INT DEFAULT NULL
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_teklif Teklifler%ROWTYPE;
    v_kullanici_id INT := NULLIF(current_setting('app.kullanici_id', true), '')::INT;
    v_teslimat_adres_id INT;
    v_fatura_adres_id INT;
BEGIN
    IF v_kullanici_id IS NULL THEN
        RAISE EXCEPTION 'Sipariş oluşturulamadı: app.kullanici_id ayarlanmamış'
            USING HINT = 'Önce SET app.kullanici_id = ''<kullanıcı kimliği>'' çalıştırın.';
    END IF;

    -- Satır kilitlenir: iki kişi aynı teklifi aynı anda siparişe çeviremez
    SELECT * INTO v_teklif FROM Teklifler WHERE teklif_id = p_teklif_id FOR UPDATE;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Teklif bulunamadı (teklif_id=%)', p_teklif_id;
    END IF;

    IF v_teklif.durum <> 'KABUL' THEN
        RAISE EXCEPTION 'Yalnızca KABUL edilen teklif siparişe çevrilir (% rev. %, durum: %)',
            v_teklif.teklif_no, v_teklif.revizyon_no, v_teklif.durum;
    END IF;

    IF NOT EXISTS (SELECT 1 FROM Teklif_Detaylari WHERE teklif_id = p_teklif_id) THEN
        RAISE EXCEPTION 'Teklifin kalemi yok (% rev. %)', v_teklif.teklif_no, v_teklif.revizyon_no;
    END IF;

    SELECT adres_id INTO v_teslimat_adres_id
      FROM Adresler
     WHERE isletme_id = v_teklif.alici_isletme_id
     ORDER BY CASE adres_tipi WHEN 'SEVK' THEN 1 WHEN 'MERKEZ' THEN 2 ELSE 3 END, adres_id
     LIMIT 1;

    SELECT adres_id INTO v_fatura_adres_id
      FROM Adresler
     WHERE isletme_id = v_teklif.alici_isletme_id
     ORDER BY CASE adres_tipi WHEN 'FATURA' THEN 1 WHEN 'MERKEZ' THEN 2 ELSE 3 END, adres_id
     LIMIT 1;

    IF v_teslimat_adres_id IS NULL THEN
        RAISE EXCEPTION 'Alıcı işletmenin kayıtlı adresi yok (isletme_id=%)', v_teklif.alici_isletme_id;
    END IF;

    INSERT INTO Siparisler (siparis_no, alici_isletme_id, satici_isletme_id, teklif_id,
                            teslimat_adres_id, fatura_adres_id, durum_id,
                            para_birimi_id, kur_degeri, olusturan_id)
    VALUES (
        format('SIP-%s-T%s', to_char(now(), 'YYYY'), lpad(p_teklif_id::TEXT, 6, '0')),
        v_teklif.alici_isletme_id, v_teklif.satici_isletme_id, p_teklif_id,
        v_teslimat_adres_id, v_fatura_adres_id,
        (SELECT durum_id FROM Siparis_Durumlari WHERE kod = 'TASLAK'),
        v_teklif.para_birimi_id, v_teklif.kur_degeri, v_kullanici_id
    )
    RETURNING siparis_id INTO p_siparis_id;

    -- Fiyat, iskonto ve KDV teklifteki değerleriyle kopyalanır. genel_toplam'ı trg_belge_toplam hesaplar.
    INSERT INTO Siparis_Detaylari (siparis_id, varyant_id, birim_id, miktar, birim_fiyat, iskonto_orani, kdv_orani)
    SELECT p_siparis_id, varyant_id, birim_id, miktar, birim_fiyat, iskonto_orani, kdv_orani
      FROM Teklif_Detaylari
     WHERE teklif_id = p_teklif_id
     ORDER BY teklif_detay_id;

    UPDATE Teklifler SET durum = 'SIPARIS' WHERE teklif_id = p_teklif_id;
END;
$$;
