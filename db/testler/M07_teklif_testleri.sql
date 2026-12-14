-- Modül M7 (Teklif ve Sözleşme) Kısıt Doğrulama Denemeleri (Hatalı INSERT Senaryoları)
-- Sahibi: Zekeriya
-- Ön koşul: db/kur.sql, M01-M04 verileri ve M07_teklif_veri.sql yüklenmiş olmalıdır.
-- Not: Her hatalı INSERT tek tek çalıştırılmış, alınan PostgreSQL hata mesajı ve ilgili kısıt altına yorum olarak eklenmiştir.

-- Deneme 1 (Zk-M7): Geçersiz usul değeriyle teklif talebi ekleme
-- INSERT INTO Teklif_Talepleri (alici_isletme_id, olusturan_id, rfq_no, baslik, usul, son_teklif_tarihi, durum) VALUES ((SELECT isletme_id FROM Isletmeler ORDER BY isletme_id LIMIT 1), (SELECT kullanici_id FROM Kullanicilar ORDER BY kullanici_id LIMIT 1), 'RFQ-HATA-1', 'Hatalı usul', 'GIZLI', '2027-01-10 17:00:00+03', 'ACIK');
-- Hata Mesajı: ERROR: new row for relation "teklif_talepleri" violates check constraint "chk_teklif_talepleri_usul"
-- Detay: DETAIL:  Failing row contains (3, 1, 1, RFQ-HATA-1, Hatalı usul, GIZLI, 2027-01-10 14:00:00+00, ACIK).
-- Tetiklenen Kısıt: chk_teklif_talepleri_usul (CHECK usul IN ('ACIK','DAVETLI','DOGRUDAN'))

-- Deneme 2 (Zk-M7): Aynı rfq_no değerini ikinci kez ekleme
-- INSERT INTO Teklif_Talepleri (alici_isletme_id, olusturan_id, rfq_no, baslik, usul, son_teklif_tarihi, durum) VALUES ((SELECT isletme_id FROM Isletmeler ORDER BY isletme_id LIMIT 1), (SELECT kullanici_id FROM Kullanicilar ORDER BY kullanici_id LIMIT 1), 'RFQ-2027-0001', 'Mükerrer numara', 'ACIK', '2027-01-10 17:00:00+03', 'ACIK');
-- Hata Mesajı: ERROR: duplicate key value violates unique constraint "teklif_talepleri_rfq_no_key"
-- Detay: DETAIL:  Key (rfq_no)=(RFQ-2027-0001) already exists.
-- Tetiklenen Kısıt: teklif_talepleri_rfq_no_key (UNIQUE kısıtı)

-- Deneme 3 (Zk-M7): Teklif talep kaleminde sıfır miktar girme
-- INSERT INTO Teklif_Talep_Kalemleri (rfq_id, urun_id, birim_id, miktar) VALUES ((SELECT rfq_id FROM Teklif_Talepleri ORDER BY rfq_id LIMIT 1), (SELECT urun_id FROM Urunler ORDER BY urun_id LIMIT 1), (SELECT birim_id FROM Birimler ORDER BY birim_id LIMIT 1), 0);
-- Hata Mesajı: ERROR: new row for relation "teklif_talep_kalemleri" violates check constraint "chk_teklif_talep_kalemleri_miktar"
-- Detay: DETAIL:  Failing row contains (4, 1, 1, 1, 0.000, null, null).
-- Tetiklenen Kısıt: chk_teklif_talep_kalemleri_miktar (CHECK miktar > 0)

-- Deneme 4 (Zk-M7): Alıcı ve satıcı aynı işletme olan teklif ekleme
-- INSERT INTO Teklifler (alici_isletme_id, satici_isletme_id, para_birimi_id, teklif_no, gecerlilik_bitis, durum) VALUES ((SELECT isletme_id FROM Isletmeler ORDER BY isletme_id LIMIT 1), (SELECT isletme_id FROM Isletmeler ORDER BY isletme_id LIMIT 1), (SELECT para_birimi_id FROM Para_Birimleri ORDER BY para_birimi_id LIMIT 1), 'TKL-HATA-1', '2027-02-01', 'TASLAK');
-- Hata Mesajı: ERROR: new row for relation "teklifler" violates check constraint "chk_teklifler_alici_satici"
-- Detay: DETAIL:  Failing row contains (4, null, 1, 1, 1, TKL-HATA-1, 1, 1.0000, 2027-02-01, 0, 0.00, TASLAK).
-- Tetiklenen Kısıt: chk_teklifler_alici_satici (CHECK alici <> satici)

-- Deneme 5 (Zk-M7): Aynı teklif numarası ve aynı revizyon numarasını ikinci kez ekleme
-- INSERT INTO Teklifler (alici_isletme_id, satici_isletme_id, para_birimi_id, teklif_no, revizyon_no, gecerlilik_bitis, durum) VALUES ((SELECT isletme_id FROM Isletmeler ORDER BY isletme_id LIMIT 1), (SELECT isletme_id FROM Isletmeler ORDER BY isletme_id OFFSET 1 LIMIT 1), (SELECT para_birimi_id FROM Para_Birimleri ORDER BY para_birimi_id LIMIT 1), 'TKL-2027-0001', 1, '2027-02-01', 'TASLAK');
-- Hata Mesajı: ERROR: duplicate key value violates unique constraint "uq_teklifler_no_revizyon"
-- Detay: DETAIL:  Key (teklif_no, revizyon_no)=(TKL-2027-0001, 1) already exists.
-- Tetiklenen Kısıt: uq_teklifler_no_revizyon (UNIQUE (teklif_no, revizyon_no))

-- Deneme 6 (Zk-M7): RFQ'yu açan alıcıdan farklı bir alıcı ile RFQ'ya bağlı teklif ekleme (bileşik FK)
-- INSERT INTO Teklifler (rfq_id, alici_isletme_id, satici_isletme_id, para_birimi_id, teklif_no, gecerlilik_bitis, durum) VALUES ((SELECT rfq_id FROM Teklif_Talepleri WHERE rfq_no = 'RFQ-2027-0001'), (SELECT isletme_id FROM Isletmeler ORDER BY isletme_id OFFSET 1 LIMIT 1), (SELECT isletme_id FROM Isletmeler ORDER BY isletme_id LIMIT 1), (SELECT para_birimi_id FROM Para_Birimleri ORDER BY para_birimi_id LIMIT 1), 'TKL-HATA-2', '2027-02-01', 'TASLAK');
-- Hata Mesajı: ERROR: insert or update on table "teklifler" violates foreign key constraint "fk_teklifler_rfq_alici"
-- Detay: DETAIL:  Key (rfq_id, alici_isletme_id)=(1, 2) is not present in table "teklif_talepleri".
-- Tetiklenen Kısıt: fk_teklifler_rfq_alici (bileşik FOREIGN KEY (rfq_id, alici_isletme_id))

-- Deneme 7 (Zk-M7): Teklif detayında iskonto oranını 100'ün üstünde girme
-- INSERT INTO Teklif_Detaylari (teklif_id, varyant_id, birim_id, miktar, birim_fiyat, iskonto_orani, kdv_orani) VALUES ((SELECT teklif_id FROM Teklifler ORDER BY teklif_id LIMIT 1), (SELECT varyant_id FROM Urun_Varyantlari ORDER BY varyant_id LIMIT 1), (SELECT birim_id FROM Birimler ORDER BY birim_id LIMIT 1), 10, 5.00, 150, 20);
-- Hata Mesajı: ERROR: new row for relation "teklif_detaylari" violates check constraint "chk_teklif_detaylari_iskonto"
-- Detay: DETAIL:  Failing row contains (4, 1, null, 1, 1, 10.000, 5.00, 150.00, 20.00, null).
-- Tetiklenen Kısıt: chk_teklif_detaylari_iskonto (CHECK iskonto 0-100 arası)

-- Deneme 8 (Zk-M7): Bitiş tarihi başlangıç tarihinden önce olan çerçeve sözleşme ekleme
-- INSERT INTO Cerceve_Sozlesmeler (satici_isletme_id, alici_isletme_id, para_birimi_id, sozlesme_no, tip, baslangic, bitis, odeme_vadesi_gun, durum) VALUES ((SELECT isletme_id FROM Isletmeler ORDER BY isletme_id OFFSET 1 LIMIT 1), (SELECT isletme_id FROM Isletmeler ORDER BY isletme_id LIMIT 1), (SELECT para_birimi_id FROM Para_Birimleri ORDER BY para_birimi_id LIMIT 1), 'SZL-HATA-1', 'YILLIK', '2027-06-01', '2027-01-01', 30, 'TASLAK');
-- Hata Mesajı: ERROR: new row for relation "cerceve_sozlesmeler" violates check constraint "chk_cerceve_sozlesmeler_tarih"
-- Detay: DETAIL:  Failing row contains (3, 2, 1, 1, SZL-HATA-1, YILLIK, 2027-06-01, 2027-01-01, 30, TASLAK).
-- Tetiklenen Kısıt: chk_cerceve_sozlesmeler_tarih (CHECK bitis > baslangic)

-- Deneme 9 (Zk-M7): Sözleşme kaleminde taahhüt miktarını sıfır girme
-- INSERT INTO Sozlesme_Kalemleri (sozlesme_id, varyant_id, birim_id, taahhut_miktar, sabit_birim_fiyat) VALUES ((SELECT sozlesme_id FROM Cerceve_Sozlesmeler WHERE sozlesme_no = 'SZL-2027-0002'), (SELECT varyant_id FROM Urun_Varyantlari ORDER BY varyant_id LIMIT 1), (SELECT birim_id FROM Birimler ORDER BY birim_id LIMIT 1), 0, 10.00);
-- Hata Mesajı: ERROR: new row for relation "sozlesme_kalemleri" violates check constraint "chk_sozlesme_kalemleri_miktar"
-- Detay: DETAIL:  Failing row contains (2, 1, 1, 0.000, 10.00).
-- Tetiklenen Kısıt: chk_sozlesme_kalemleri_miktar (CHECK taahhut_miktar > 0)

-- Tetikleyici ve prosedür denemeleri (Tur 4)
-- Ön koşul: db/04_fonksiyon_trigger altındaki trg_belge_toplam ve sp_tekliften_siparis_olustur dosyaları ile M08_siparis_veri.sql yüklenmiş olmalıdır.
-- Not: Veriyi değiştiren denemeler BEGIN ... ROLLBACK arasındadır, kalıcı değişiklik yapmaz.
-- Not: CALL içinde alt sorgu kullanılamaz. Kimlikler sıfırdan kuruluma göredir: 1 = TKL-2027-0001 rev. 1, 2 = rev. 2, 3 = TKL-2027-0002.

-- Kontrol 1 (Tur4): Teklife kalem eklenince genel_toplam kendiliğinden artar (7500 + 10 x 10,00 x 1,20)
-- BEGIN;
-- INSERT INTO Teklif_Detaylari (teklif_id, varyant_id, birim_id, miktar, birim_fiyat, kdv_orani) VALUES ((SELECT teklif_id FROM Teklifler WHERE teklif_no = 'TKL-2027-0001' AND revizyon_no = 1), (SELECT varyant_id FROM Urun_Varyantlari ORDER BY varyant_id LIMIT 1), (SELECT birim_id FROM Birimler ORDER BY birim_id LIMIT 1), 10, 10.00, 20);
-- SELECT genel_toplam FROM Teklifler WHERE teklif_no = 'TKL-2027-0001' AND revizyon_no = 1;
-- ROLLBACK;
-- Sonuç: 7620.00

-- Kontrol 2 (Tur4): KABUL edilen teklif siparişe çevrilir; teklif SIPARIS olur, sipariş toplamı teklifle aynıdır
-- BEGIN;
-- SET LOCAL app.kullanici_id = '1';
-- UPDATE Teklifler SET durum = 'KABUL' WHERE teklif_no = 'TKL-2027-0001' AND revizyon_no = 1;
-- CALL sp_tekliften_siparis_olustur(1);
-- SELECT t.durum, s.genel_toplam FROM Siparisler s JOIN Teklifler t ON t.teklif_id = s.teklif_id WHERE t.teklif_no = 'TKL-2027-0001' AND t.revizyon_no = 1;
-- ROLLBACK;
-- Sonuç: SIPARIS, 7500.00

-- Deneme 10 (Tur4): Siparişe dönüşmüş teklifi ikinci kez çevirme
-- BEGIN;
-- SET LOCAL app.kullanici_id = '1';
-- CALL sp_tekliften_siparis_olustur(2);
-- ROLLBACK;
-- Hata Mesajı: ERROR: Yalnızca KABUL edilen teklif siparişe çevrilir (TKL-2027-0001 rev. 2, durum: SIPARIS)

-- Deneme 11 (Tur4): Kalemi olmayan teklifi çevirme
-- BEGIN;
-- SET LOCAL app.kullanici_id = '1';
-- UPDATE Teklifler SET durum = 'KABUL' WHERE teklif_no = 'TKL-2027-0002';
-- CALL sp_tekliften_siparis_olustur(3);
-- ROLLBACK;
-- Hata Mesajı: ERROR: Teklifin kalemi yok (TKL-2027-0002 rev. 1)
