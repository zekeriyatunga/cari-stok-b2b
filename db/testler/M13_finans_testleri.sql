-- Modül M13 (Ödeme ve Finans, Tablo 84-88) Kısıt Doğrulama Denemeleri (Hatalı INSERT Senaryoları)
-- Sahibi: Emin
-- Ön koşul: db/kur.sql, M01-M03 verileri ve M13_finans_veri.sql yüklenmiş olmalıdır.
-- Not: Her hatalı INSERT tek tek çalıştırılmış, alınan PostgreSQL hata mesajı ve ilgili kısıt altına yorum olarak eklenmiştir.

-- Deneme 1 (Em-03): Geçersiz IBAN biçimiyle banka hesabı ekleme
-- INSERT INTO Banka_Hesaplari (isletme_id, banka_id, para_birimi_id, iban, hesap_tipi) VALUES ((SELECT isletme_id FROM Isletmeler ORDER BY isletme_id LIMIT 1), (SELECT banka_id FROM Bankalar ORDER BY banka_id LIMIT 1), (SELECT para_birimi_id FROM Para_Birimleri ORDER BY para_birimi_id LIMIT 1), 'TR12-HATALI-IBAN', 'VADESIZ');
-- Hata Mesajı: ERROR: new row for relation "banka_hesaplari" violates check constraint "chk_banka_hesaplari_iban"
-- Detay: DETAIL:  Failing row contains (3, 1, 1, 1, TR12-HATALI-IBAN, VADESIZ).
-- Tetiklenen Kısıt: chk_banka_hesaplari_iban (CHECK IBAN biçimi (regex))

-- Deneme 2 (Em-03): Geçersiz hesap_tipi ile banka hesabı ekleme
-- INSERT INTO Banka_Hesaplari (isletme_id, banka_id, para_birimi_id, iban, hesap_tipi) VALUES ((SELECT isletme_id FROM Isletmeler ORDER BY isletme_id LIMIT 1), (SELECT banka_id FROM Bankalar ORDER BY banka_id LIMIT 1), (SELECT para_birimi_id FROM Para_Birimleri ORDER BY para_birimi_id LIMIT 1), 'TR640001200000000000000001', 'TASARRUF');
-- Hata Mesajı: ERROR: new row for relation "banka_hesaplari" violates check constraint "chk_banka_hesaplari_tip"
-- Detay: DETAIL:  Failing row contains (4, 1, 1, 1, TR640001200000000000000001, TASARRUF).
-- Tetiklenen Kısıt: chk_banka_hesaplari_tip (CHECK hesap_tipi IN ('VADESIZ','VADELI','DBS','POS'))

-- Deneme 3 (Em-03): Aynı kasa kodunu ikinci kez ekleme
-- INSERT INTO Kasalar (sube_id, para_birimi_id, kod, ad) VALUES ((SELECT sube_id FROM Isletme_Subeleri ORDER BY sube_id LIMIT 1), (SELECT para_birimi_id FROM Para_Birimleri ORDER BY para_birimi_id LIMIT 1), 'KASA-001', 'Mükerrer Kasa');
-- Hata Mesajı: ERROR: duplicate key value violates unique constraint "kasalar_kod_key"
-- Detay: DETAIL:  Key (kod)=(KASA-001) already exists.
-- Tetiklenen Kısıt: kasalar_kod_key (UNIQUE kısıtı)

-- Deneme 4 (Em-03): Negatif valor_gun ile ödeme yöntemi ekleme
-- INSERT INTO Odeme_Yontemleri (kod, ad, valor_gun) VALUES ('NEGATIF_VALOR', 'Negatif Valörlü Yöntem', -1);
-- Hata Mesajı: ERROR: new row for relation "odeme_yontemleri" violates check constraint "chk_odeme_yontemleri_valor"
-- Detay: DETAIL:  Failing row contains (8, NEGATIF_VALOR, Negatif Valörlü Yöntem, f, -1).
-- Tetiklenen Kısıt: chk_odeme_yontemleri_valor (CHECK valor_gun >= 0)
