-- Modül M10 Kısıt Doğrulama Denemeleri (Hatalı INSERT Senaryoları)
-- Sahibi: Yoldas
-- Ön koşul: db/kur.sql, M01-M04 verileri, Buğra'nın Depo_Lokasyonlari ve Parti_Lotlar verileri ve M10_uretim_veri.sql yüklenmiş olmalıdır.
-- Not: Her hatalı INSERT tek tek çalıştırılmış, alınan PostgreSQL hata mesajı ve ilgili kısıt altına yorum olarak eklenmiştir.
-- Not 2: Lotlar M06_depo_veri.sql'den gelir: LOT-2026-001 ONAYLI, LOT-2026-002 KARANTINA, LOT-2026-003 RED.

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

-- Deneme 7 (Yo-10): Reçeteye bileşen olarak reçetenin kendi mamulünü (pansuman seti) ekleme
-- INSERT INTO Recete_Bilesenleri (recete_id, bilesen_varyant_id, birim_id, miktar) VALUES ((SELECT recete_id FROM Receteler WHERE kod = 'RCT-PANSUMAN-01'), (SELECT varyant_id FROM Urun_Varyantlari WHERE sku = 'SET-PANSUMAN-01-STD'), (SELECT birim_id FROM Birimler WHERE kod = 'ADET'), 1);
-- Hata Mesajı: ERROR: Reçete 1 için bileşen, reçetenin mamulü (varyant_id=5) olamaz
-- Tetiklenen Kısıt: trg_recete_bilesen_kontrol (tetikleyici: bileşen reçetenin mamulü olamaz)

-- Kontrol 1 (Yo-10): Mamul dışında bir varyant (termometre) bileşen olarak ekleniyor
-- INSERT INTO Recete_Bilesenleri (recete_id, bilesen_varyant_id, birim_id, miktar) VALUES ((SELECT recete_id FROM Receteler WHERE kod = 'RCT-PANSUMAN-01'), (SELECT varyant_id FROM Urun_Varyantlari WHERE sku = 'TRM-DIJ-01-STD'), (SELECT birim_id FROM Birimler WHERE kod = 'ADET'), 1) RETURNING recete_id, bilesen_varyant_id, miktar;
-- Sonuç: (1, 4, 1.0000)

-- Kontrol 2 (Yo-10): M06 verisindeki üç lotun durumu; M10 verisi ilk lota uygun sonuçlar ekliyor, ONAYLI kalıyor
-- SELECT lot_no, kalite_durumu FROM Parti_Lotlar ORDER BY lot_id;
-- Sonuç: (LOT-2026-001, ONAYLI); (LOT-2026-002, KARANTINA); (LOT-2026-003, RED)

-- Kontrol 3 (Yo-10): KARANTINA'daki lotta (LOT-2026-002) kritik kriter (AMBALAJ) uygun değil sonucu lotu RED yapıyor
-- INSERT INTO Kalite_Kontrol_Kayitlari (lot_id, kriter_id, uzman_id, olculen_deger, uygun_mu) VALUES ((SELECT lot_id FROM Parti_Lotlar WHERE lot_no = 'LOT-2026-002'), (SELECT kriter_id FROM Kalite_Kontrol_Kriterleri WHERE kod = 'AMBALAJ'), (SELECT kullanici_id FROM Kullanicilar WHERE kullanici_adi = 'zekeriya.admin'), NULL, FALSE);
-- SELECT kalite_durumu FROM Parti_Lotlar WHERE lot_no = 'LOT-2026-002';
-- Sonuç: RED

-- Kontrol 4 (Yo-10): Kritik olmayan kriterde (NEM) uygun değil sonucu lotun durumunu değiştirmiyor
-- INSERT INTO Kalite_Kontrol_Kayitlari (lot_id, kriter_id, uzman_id, olculen_deger, uygun_mu) VALUES ((SELECT lot_id FROM Parti_Lotlar WHERE lot_no = 'LOT-2026-002'), (SELECT kriter_id FROM Kalite_Kontrol_Kriterleri WHERE kod = 'NEM'), (SELECT kullanici_id FROM Kullanicilar WHERE kullanici_adi = 'zekeriya.admin'), 15.0, FALSE);
-- SELECT kalite_durumu FROM Parti_Lotlar WHERE lot_no = 'LOT-2026-002';
-- Sonuç: KARANTINA

-- Kontrol 5 (Yo-10): Tek kritik kriter (AMBALAJ) uygun olunca lot KARANTINA'dan ONAYLI'ya geçiyor
-- INSERT INTO Kalite_Kontrol_Kayitlari (lot_id, kriter_id, uzman_id, olculen_deger, uygun_mu) VALUES ((SELECT lot_id FROM Parti_Lotlar WHERE lot_no = 'LOT-2026-002'), (SELECT kriter_id FROM Kalite_Kontrol_Kriterleri WHERE kod = 'AMBALAJ'), (SELECT kullanici_id FROM Kullanicilar WHERE kullanici_adi = 'zekeriya.admin'), NULL, TRUE);
-- SELECT kalite_durumu FROM Parti_Lotlar WHERE lot_no = 'LOT-2026-002';
-- Sonuç: ONAYLI

-- Kontrol 6 (Yo-10): RED olan lot, sonradan gelen uygun sonuçla ONAYLI olmuyor (RED kalıcı)
-- INSERT INTO Kalite_Kontrol_Kayitlari (lot_id, kriter_id, uzman_id, olculen_deger, uygun_mu) VALUES ((SELECT lot_id FROM Parti_Lotlar WHERE lot_no = 'LOT-2026-002'), (SELECT kriter_id FROM Kalite_Kontrol_Kriterleri WHERE kod = 'AMBALAJ'), (SELECT kullanici_id FROM Kullanicilar WHERE kullanici_adi = 'zekeriya.admin'), NULL, FALSE);
-- INSERT INTO Kalite_Kontrol_Kayitlari (lot_id, kriter_id, uzman_id, olculen_deger, uygun_mu) VALUES ((SELECT lot_id FROM Parti_Lotlar WHERE lot_no = 'LOT-2026-002'), (SELECT kriter_id FROM Kalite_Kontrol_Kriterleri WHERE kod = 'NEM'), (SELECT kullanici_id FROM Kullanicilar WHERE kullanici_adi = 'zekeriya.admin'), 7.5, TRUE);
-- SELECT kalite_durumu FROM Parti_Lotlar WHERE lot_no = 'LOT-2026-002';
-- Sonuç: RED

-- Kontrol 7 (Yo-10): Sonuç sonradan düzeltilince de çalışıyor: ONAYLI lotun (LOT-2026-001) kritik sonucu uygun değil yapılınca lot RED
-- UPDATE Kalite_Kontrol_Kayitlari SET uygun_mu = FALSE WHERE lot_id = (SELECT lot_id FROM Parti_Lotlar WHERE lot_no = 'LOT-2026-001') AND kriter_id = (SELECT kriter_id FROM Kalite_Kontrol_Kriterleri WHERE kod = 'AMBALAJ');
-- SELECT kalite_durumu FROM Parti_Lotlar WHERE lot_no = 'LOT-2026-001';
-- Sonuç: RED

-- Kontrol 8 (Yo-10): Kritik olmayan sonucun (NEM) uygun değil diye düzeltilmesi ONAYLI lotun durumunu değiştirmiyor
-- UPDATE Kalite_Kontrol_Kayitlari SET uygun_mu = FALSE WHERE lot_id = (SELECT lot_id FROM Parti_Lotlar WHERE lot_no = 'LOT-2026-001') AND kriter_id = (SELECT kriter_id FROM Kalite_Kontrol_Kriterleri WHERE kod = 'NEM');
-- SELECT kalite_durumu FROM Parti_Lotlar WHERE lot_no = 'LOT-2026-001';
-- Sonuç: ONAYLI

-- Kontrol 9 (Yo-10): Kritik sonuç uygun değil yapılıp sonra yeniden uygun yapılsa da lot RED kalıyor
-- UPDATE Kalite_Kontrol_Kayitlari SET uygun_mu = FALSE WHERE lot_id = (SELECT lot_id FROM Parti_Lotlar WHERE lot_no = 'LOT-2026-001') AND kriter_id = (SELECT kriter_id FROM Kalite_Kontrol_Kriterleri WHERE kod = 'AMBALAJ');
-- UPDATE Kalite_Kontrol_Kayitlari SET uygun_mu = TRUE WHERE lot_id = (SELECT lot_id FROM Parti_Lotlar WHERE lot_no = 'LOT-2026-001') AND kriter_id = (SELECT kriter_id FROM Kalite_Kontrol_Kriterleri WHERE kod = 'AMBALAJ');
-- SELECT kalite_durumu FROM Parti_Lotlar WHERE lot_no = 'LOT-2026-001';
-- Sonuç: RED

-- Kontrol 10 (Yo-10): Kritik kriteri olmayan kategorideki (MED-CIHAZ) lot, kritik olmayan bir kriterde uygun değil sonucuyla kendiliğinden onaylanmıyor, KARANTINA'da kalıyor
-- INSERT INTO Parti_Lotlar (varyant_id, lot_no) VALUES ((SELECT varyant_id FROM Urun_Varyantlari WHERE sku = 'TRM-DIJ-01-STD'), 'LOT-TEST-CIHAZ');
-- INSERT INTO Kalite_Kontrol_Kriterleri (kategori_id, kod, ad, kritik_mi) VALUES ((SELECT kategori_id FROM Kategoriler WHERE kod = 'MED-CIHAZ'), 'EKRAN', 'Ekran okunabilirliği', FALSE);
-- INSERT INTO Kalite_Kontrol_Kayitlari (lot_id, kriter_id, uzman_id, uygun_mu) VALUES ((SELECT lot_id FROM Parti_Lotlar WHERE lot_no = 'LOT-TEST-CIHAZ'), (SELECT kriter_id FROM Kalite_Kontrol_Kriterleri WHERE kod = 'EKRAN'), (SELECT kullanici_id FROM Kullanicilar WHERE kullanici_adi = 'zekeriya.admin'), FALSE);
-- SELECT kalite_durumu FROM Parti_Lotlar WHERE lot_no = 'LOT-TEST-CIHAZ';
-- Sonuç: KARANTINA

-- Deneme 8 (Yo-10): Sonucu (uygun_mu) boş bırakılan kalite kaydı ekleme
-- INSERT INTO Kalite_Kontrol_Kayitlari (lot_id, kriter_id, uzman_id, olculen_deger, uygun_mu) VALUES ((SELECT lot_id FROM Parti_Lotlar WHERE lot_no = 'LOT-2026-002'), (SELECT kriter_id FROM Kalite_Kontrol_Kriterleri WHERE kod = 'NEM'), (SELECT kullanici_id FROM Kullanicilar WHERE kullanici_adi = 'zekeriya.admin'), 8.0, NULL);
-- Hata Mesajı: ERROR: null value in column "uygun_mu" of relation "kalite_kontrol_kayitlari" violates not-null constraint
-- Detay: Failing row contains (9, 2, 2, 1, 8.0000, null, 2026-12-14 22:51:33.01711+03).
-- Tetiklenen Kısıt: uygun_mu NOT NULL kısıtı (tetikleyici sonuç bilinmeden çalışmaz)

