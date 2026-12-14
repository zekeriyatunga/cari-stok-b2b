-- Modül M10 Kısıt Doğrulama Denemeleri (Hatalı INSERT Senaryoları)
-- Sahibi: Yoldas
-- Ön koşul: db/kur.sql, M01-M04 verileri, Buğra'nın Depo_Lokasyonlari ve Parti_Lotlar verileri ve M10_uretim_veri.sql yüklenmiş olmalıdır.
-- Not: Her hatalı INSERT tek tek çalıştırılmış, alınan PostgreSQL hata mesajı ve ilgili kısıt altına yorum olarak eklenmiştir.

-- Deneme 1 (Tur4-M10): Aynı mamul varyantı için aynı versiyon numarasıyla ikinci reçete ekleme
-- INSERT INTO Receteler (mamul_varyant_id, kod, versiyon) VALUES ((SELECT varyant_id FROM Urun_Varyantlari WHERE sku = 'SET-PANSUMAN-01-STD'), 'RCT-PANSUMAN-01B', 1);
-- Hata Mesajı: ERROR: duplicate key value violates unique constraint "uq_receteler_mamul_versiyon"
-- Detay: Key (mamul_varyant_id, versiyon)=(5, 1) already exists.
-- Tetiklenen Kısıt: uq_receteler_mamul_versiyon (UNIQUE(mamul_varyant_id, versiyon) tablo kısıtı)

-- Deneme 2 (Tur4-M10): Fire oranı 100'den büyük (150) reçete bileşeni ekleme
-- INSERT INTO Recete_Bilesenleri (recete_id, bilesen_varyant_id, birim_id, miktar, fire_orani) VALUES ((SELECT recete_id FROM Receteler WHERE kod = 'RCT-PANSUMAN-01'), (SELECT varyant_id FROM Urun_Varyantlari WHERE sku = 'TRM-DIJ-01-STD'), (SELECT birim_id FROM Birimler WHERE kod = 'ADET'), 1, 150);
-- Hata Mesajı: ERROR: new row for relation "recete_bilesenleri" violates check constraint "chk_recete_bilesenleri_fire"
-- Detay: Failing row contains (1, 4, 1, 1.0000, 150.00).
-- Tetiklenen Kısıt: chk_recete_bilesenleri_fire (CHECK fire_orani 0 ile 100 arası kısıtı)

-- Deneme 3 (Tur4-M10): Listede olmayan durum (BEKLIYOR) ile üretim emri ekleme
-- INSERT INTO Uretim_Emirleri (recete_id, uretim_lokasyon_id, emir_no, planlanan_miktar, sorumlu_id, durum) VALUES ((SELECT recete_id FROM Receteler WHERE kod = 'RCT-PANSUMAN-01'), (SELECT lokasyon_id FROM Depo_Lokasyonlari ORDER BY lokasyon_id LIMIT 1), 'UE-HATA-1', 100, (SELECT kullanici_id FROM Kullanicilar WHERE kullanici_adi = 'zekeriya.admin'), 'BEKLIYOR');
-- Hata Mesajı: ERROR: new row for relation "uretim_emirleri" violates check constraint "chk_uretim_emirleri_durum"
-- Detay: Failing row contains (2, 1, 1, UE-HATA-1, 100.000, 1, BEKLIYOR, null, null).
-- Tetiklenen Kısıt: chk_uretim_emirleri_durum (CHECK durum IN ('PLANLANDI','BASLADI','TAMAMLANDI','IPTAL') kısıtı)

-- Deneme 4 (Tur4-M10): Bitişi başlangıcından önce olan üretim emri ekleme
-- INSERT INTO Uretim_Emirleri (recete_id, uretim_lokasyon_id, emir_no, planlanan_miktar, sorumlu_id, durum, baslangic, bitis) VALUES ((SELECT recete_id FROM Receteler WHERE kod = 'RCT-PANSUMAN-01'), (SELECT lokasyon_id FROM Depo_Lokasyonlari ORDER BY lokasyon_id LIMIT 1), 'UE-HATA-2', 100, (SELECT kullanici_id FROM Kullanicilar WHERE kullanici_adi = 'zekeriya.admin'), 'TAMAMLANDI', '2027-02-10 08:00:00+03', '2027-02-09 17:00:00+03');
-- Hata Mesajı: ERROR: new row for relation "uretim_emirleri" violates check constraint "chk_uretim_emirleri_tarih"
-- Detay: Failing row contains (3, 1, 1, UE-HATA-2, 100.000, 1, TAMAMLANDI, 2027-02-10 08:00:00+03, 2027-02-09 17:00:00+03).
-- Tetiklenen Kısıt: chk_uretim_emirleri_tarih (CHECK bitis IS NULL OR bitis >= baslangic kısıtı)

-- Deneme 5 (Tur4-M10): min_deger değeri max_deger'den büyük kalite kriteri ekleme
-- INSERT INTO Kalite_Kontrol_Kriterleri (kategori_id, kod, ad, min_deger, max_deger) VALUES ((SELECT kategori_id FROM Kategoriler WHERE kod = 'MED-SARF'), 'PH', 'pH değeri', 9, 4);
-- Hata Mesajı: ERROR: new row for relation "kalite_kontrol_kriterleri" violates check constraint "chk_kalite_kontrol_kriterleri_min_max"
-- Detay: Failing row contains (3, 3, PH, pH değeri, 9.0000, 4.0000, t).
-- Tetiklenen Kısıt: chk_kalite_kontrol_kriterleri_min_max (CHECK min_deger <= max_deger kısıtı, ikisi de doluysa)

-- Deneme 6 (Tur4-M10): Aynı lot için aynı kriterin ikinci kez kaydedilmesi
-- INSERT INTO Kalite_Kontrol_Kayitlari (lot_id, kriter_id, uzman_id, olculen_deger, uygun_mu) VALUES ((SELECT lot_id FROM Parti_Lotlar ORDER BY lot_id LIMIT 1), (SELECT kriter_id FROM Kalite_Kontrol_Kriterleri WHERE kod = 'AMBALAJ'), (SELECT kullanici_id FROM Kullanicilar WHERE kullanici_adi = 'zekeriya.admin'), NULL, FALSE);
-- Hata Mesajı: ERROR: duplicate key value violates unique constraint "uq_kalite_kontrol_kayitlari_lot_kriter"
-- Detay: Key (lot_id, kriter_id)=(1, 1) already exists.
-- Tetiklenen Kısıt: uq_kalite_kontrol_kayitlari_lot_kriter (UNIQUE(lot_id, kriter_id) tablo kısıtı)

