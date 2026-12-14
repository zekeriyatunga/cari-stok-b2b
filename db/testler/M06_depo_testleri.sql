-- Modül M6 Kısıt Doğrulama Denemeleri (Hatalı INSERT Senaryoları)
-- Sahibi: Bugra
-- Ön koşul: db/kur.sql, M01_referans_veri.sql, M02_isletme_veri.sql ve M06_depo_veri.sql yüklenmiş olmalıdır.
-- Not: Her hatalı INSERT tek tek çalıştırılmış, alınan PostgreSQL hata mesajı ve ilgili kısıt altına yorum olarak eklenmiştir.

-- Deneme 1 (Bu-02): Hareket_Tipleri için geçersiz yon değeri (0) ekleme
-- INSERT INTO Hareket_Tipleri (kod, ad, yon) VALUES ('GECERSIZ_YON', 'Geçersiz Yön Denemesi', 0);
-- Hata Mesajı: ERROR: new row for relation "hareket_tipleri" violates check constraint "chk_hareket_tipleri_yon"
-- Detay: Failing row contains (11, GECERSIZ_YON, Geçersiz Yön Denemesi, 0).
-- Tetiklenen Kısıt: chk_hareket_tipleri_yon (CHECK yon IN (-1, 1) kısıtı)

-- Deneme 2 (Bu-02): Hareket_Tipleri için aynı kod değerini ikinci kez ekleme
-- INSERT INTO Hareket_Tipleri (kod, ad, yon) VALUES ('ALIS_GIRIS', 'Mükerrer Hareket Tipi', 1);
-- Hata Mesajı: ERROR: duplicate key value violates unique constraint "hareket_tipleri_kod_key"
-- Detay: Key (kod)=(ALIS_GIRIS) already exists.
-- Tetiklenen Kısıt: hareket_tipleri_kod_key (UNIQUE kısıtı)

-- Deneme 3 (Bu-03): Depolar için geçersiz depo_tipi ekleme
-- INSERT INTO Depolar (sube_id, kod, ad, depo_tipi) VALUES ((SELECT sube_id FROM Isletme_Subeleri ORDER BY sube_id LIMIT 1), 'DEP-HATA-1', 'Geçersiz Tip Depo', 'GECERSIZ');
-- Hata Mesajı: ERROR: new row for relation "depolar" violates check constraint "chk_depolar_tip"
-- Detay: Failing row contains (3, 1, DEP-HATA-1, Geçersiz Tip Depo, GECERSIZ, null, null).
-- Tetiklenen Kısıt: chk_depolar_tip (CHECK depo_tipi IN (...) kısıtı)

-- Deneme 4 (Bu-03): Depolar için minimum sıcaklığı maksimum sıcaklıktan büyük/eşit girme
-- INSERT INTO Depolar (sube_id, kod, ad, depo_tipi, min_sicaklik_c, max_sicaklik_c) VALUES ((SELECT sube_id FROM Isletme_Subeleri ORDER BY sube_id LIMIT 1), 'DEP-HATA-2', 'Hatalı Sıcaklık Depo', 'SOGUK', 10.00, 5.00);
-- Hata Mesajı: ERROR: new row for relation "depolar" violates check constraint "chk_depolar_sicaklik"
-- Detay: Failing row contains (4, 1, DEP-HATA-2, Hatalı Sıcaklık Depo, SOGUK, 10.00, 5.00).
-- Tetiklenen Kısıt: chk_depolar_sicaklik (CHECK min_sicaklik_c < max_sicaklik_c kısıtı)

-- Deneme 5 (Bu-03): Depolar için var olmayan sube_id ile kayıt ekleme
-- INSERT INTO Depolar (sube_id, kod, ad, depo_tipi) VALUES (99999, 'DEP-HATA-3', 'Olmayan Şube Depo', 'ANA');
-- Hata Mesajı: ERROR: insert or update on table "depolar" violates foreign key constraint "depolar_sube_id_fkey"
-- Detay: Key (sube_id)=(99999) is not present in table "isletme_subeleri".
-- Tetiklenen Kısıt: depolar_sube_id_fkey (FOREIGN KEY kısıtı)

-- Deneme 6 (Bu-03): Depo_Bolgeleri için aynı depoda aynı bölge kodunu ikinci kez ekleme
-- INSERT INTO Depo_Bolgeleri (depo_id, kod, bolge_tipi) VALUES ((SELECT depo_id FROM Depolar WHERE kod = 'DEP-MRK-01'), 'RAF-A', 'RAF');
-- Hata Mesajı: ERROR: duplicate key value violates unique constraint "uq_depo_bolgeleri_depo_kod"
-- Detay: Key (depo_id, kod)=(1, RAF-A) already exists.
-- Tetiklenen Kısıt: uq_depo_bolgeleri_depo_kod (UNIQUE(depo_id, kod) tablo kısıtı)

-- Deneme 7 (Bu-03): Depo_Bolgeleri için geçersiz bolge_tipi ekleme
-- INSERT INTO Depo_Bolgeleri (depo_id, kod, bolge_tipi) VALUES ((SELECT depo_id FROM Depolar WHERE kod = 'DEP-MRK-01'), 'HATA-01', 'GECERSIZ');
-- Hata Mesajı: ERROR: new row for relation "depo_bolgeleri" violates check constraint "chk_depo_bolgeleri_tip"
-- Detay: Failing row contains (6, 1, HATA-01, GECERSIZ).
-- Tetiklenen Kısıt: chk_depo_bolgeleri_tip (CHECK bolge_tipi IN (...) kısıtı)
