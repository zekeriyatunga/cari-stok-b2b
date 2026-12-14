-- Modül M5 Kısıt Doğrulama Denemeleri (Hatalı INSERT Senaryoları)
-- Sahibi: Yoldas
-- Ön koşul: db/kur.sql, M01-M04 verileri ve M05_fiyat_veri.sql yüklenmiş olmalıdır.
-- Not: Her hatalı INSERT tek tek çalıştırılmış, alınan PostgreSQL hata mesajı ve ilgili kısıt altına yorum olarak eklenmiştir.

-- Deneme 1 (Yo-07): Mevcut kademelerle çakışan miktar aralığı (40-120) ekleme
-- INSERT INTO Fiyat_Listesi_Kalemleri (fiyat_listesi_id, varyant_id, birim_id, min_miktar, max_miktar, birim_fiyat) VALUES ((SELECT fiyat_listesi_id FROM Fiyat_Listeleri WHERE kod = 'BAYI-2027'), (SELECT varyant_id FROM Urun_Varyantlari WHERE sku = 'ELD-NTR-001-S'), (SELECT birim_id FROM Birimler WHERE kod = 'ADET'), 40, 120, 13.50);
-- Hata Mesajı: ERROR: conflicting key value violates exclusion constraint "ex_fiyat_listesi_kalemleri_cakisma"
-- Detay: Key (fiyat_listesi_id, varyant_id, birim_id, numrange(min_miktar, max_miktar))=(1, 1, 1, [40.000,120.000)) conflicts with existing key (fiyat_listesi_id, varyant_id, birim_id, numrange(min_miktar, max_miktar))=(1, 1, 1, [1.000,50.000)).
-- Tetiklenen Kısıt: ex_fiyat_listesi_kalemleri_cakisma (EXCLUDE USING gist: aynı liste, varyant ve birimde çakışan numrange)

-- Deneme 2 (Yo-07): max_miktar değeri min_miktar'dan küçük kalem ekleme
-- INSERT INTO Fiyat_Listesi_Kalemleri (fiyat_listesi_id, varyant_id, birim_id, min_miktar, max_miktar, birim_fiyat) VALUES ((SELECT fiyat_listesi_id FROM Fiyat_Listeleri WHERE kod = 'BAYI-2027'), (SELECT varyant_id FROM Urun_Varyantlari WHERE sku = 'ELD-NTR-001-M'), (SELECT birim_id FROM Birimler WHERE kod = 'ADET'), 100, 50, 13.00);
-- Hata Mesajı: ERROR: new row for relation "fiyat_listesi_kalemleri" violates check constraint "chk_fiyat_listesi_kalemleri_max"
-- Detay: Failing row contains (5, 1, 2, 1, 100.000, 50.000, 13.00).
-- Tetiklenen Kısıt: chk_fiyat_listesi_kalemleri_max (CHECK max_miktar > min_miktar kısıtı)

-- Deneme 3 (Yo-07): Aynı listeye aynı alıcıyı (Marmara Sağlık) ikinci kez atama
-- INSERT INTO Fiyat_Listesi_Musterileri (fiyat_listesi_id, alici_isletme_id, oncelik) VALUES ((SELECT fiyat_listesi_id FROM Fiyat_Listeleri WHERE kod = 'BAYI-2027'), (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '9876543210'), 2);
-- Hata Mesajı: ERROR: duplicate key value violates unique constraint "fiyat_listesi_musterileri_pkey"
-- Detay: Key (fiyat_listesi_id, alici_isletme_id)=(1, 2) already exists.
-- Tetiklenen Kısıt: fiyat_listesi_musterileri_pkey (bileşik PRIMARY KEY (fiyat_listesi_id, alici_isletme_id))

-- Deneme 4 (Yo-08): Satıcı ile alıcının aynı işletme olduğu özel fiyat ekleme
-- INSERT INTO Musteri_Ozel_Fiyatlar (satici_isletme_id, alici_isletme_id, varyant_id, birim_id, para_birimi_id, ozel_fiyat, baslangic, bitis) VALUES ((SELECT isletme_id FROM Isletmeler WHERE vergi_no = '1234567890'), (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '1234567890'), (SELECT varyant_id FROM Urun_Varyantlari WHERE sku = 'ELD-NTR-001-M'), (SELECT birim_id FROM Birimler WHERE kod = 'ADET'), (SELECT para_birimi_id FROM Para_Birimleri WHERE kod_iso = 'TRY'), 12.00, '2027-01-01', NULL);
-- Hata Mesajı: ERROR: new row for relation "musteri_ozel_fiyatlar" violates check constraint "chk_musteri_ozel_fiyatlar_satici_alici"
-- Detay: Failing row contains (2, 1, 1, 2, 1, 1, 12.00, 2027-01-01, null).
-- Tetiklenen Kısıt: chk_musteri_ozel_fiyatlar_satici_alici (CHECK satici_isletme_id <> alici_isletme_id kısıtı)

-- Deneme 5 (Yo-08): Aynı alıcı, ürün ve birim için tarihleri çakışan ikinci özel fiyat ekleme
-- INSERT INTO Musteri_Ozel_Fiyatlar (satici_isletme_id, alici_isletme_id, varyant_id, birim_id, para_birimi_id, ozel_fiyat, baslangic, bitis) VALUES ((SELECT isletme_id FROM Isletmeler WHERE vergi_no = '1234567890'), (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '9876543210'), (SELECT varyant_id FROM Urun_Varyantlari WHERE sku = 'ELD-NTR-001-S'), (SELECT birim_id FROM Birimler WHERE kod = 'ADET'), (SELECT para_birimi_id FROM Para_Birimleri WHERE kod_iso = 'TRY'), 12.75, '2027-03-01', '2027-09-30');
-- Hata Mesajı: ERROR: conflicting key value violates exclusion constraint "ex_musteri_ozel_fiyatlar_cakisma"
-- Detay: Key (satici_isletme_id, alici_isletme_id, varyant_id, birim_id, daterange(baslangic, bitis, '[]'::text))=(1, 2, 1, 1, [2027-03-01,2027-10-01)) conflicts with existing key (satici_isletme_id, alici_isletme_id, varyant_id, birim_id, daterange(baslangic, bitis, '[]'::text))=(1, 2, 1, 1, [2027-01-01,2027-07-01)).
-- Tetiklenen Kısıt: ex_musteri_ozel_fiyatlar_cakisma (EXCLUDE USING gist: aynı satıcı, alıcı, varyant, birim ve çakışan daterange)

-- Deneme 6 (Yo-08): Mal fazlası kampanyasına indirim oranı yazma
-- INSERT INTO Kampanyalar (satici_isletme_id, kod, ad, kampanya_tipi, baslangic, bitis, min_sepet_tutari, indirim_orani) VALUES ((SELECT isletme_id FROM Isletmeler WHERE vergi_no = '1234567890'), 'MF-HATA', 'Mal fazlasına oran yazma denemesi', 'MAL_FAZLASI', '2027-01-01', '2027-02-01', NULL, 5.00);
-- Hata Mesajı: ERROR: new row for relation "kampanyalar" violates check constraint "chk_kampanyalar_tip_oran"
-- Detay: Failing row contains (3, 1, MF-HATA, Mal fazlasına oran yazma denemesi, MAL_FAZLASI, 2027-01-01, 2027-02-01, null, 5.00).
-- Tetiklenen Kısıt: chk_kampanyalar_tip_oran (CHECK (kampanya_tipi = 'SEPET_ISKONTO') = (indirim_orani IS NOT NULL) kısıtı)

-- Deneme 7 (Yo-08): Sepet iskontosu kampanyasında indirim oranını boş bırakma
-- INSERT INTO Kampanyalar (satici_isletme_id, kod, ad, kampanya_tipi, baslangic, bitis, min_sepet_tutari, indirim_orani) VALUES ((SELECT isletme_id FROM Isletmeler WHERE vergi_no = '1234567890'), 'SEPET-HATA', 'Oransız sepet iskontosu denemesi', 'SEPET_ISKONTO', '2027-01-01', '2027-02-01', 10000.00, NULL);
-- Hata Mesajı: ERROR: new row for relation "kampanyalar" violates check constraint "chk_kampanyalar_tip_oran"
-- Detay: Failing row contains (4, 1, SEPET-HATA, Oransız sepet iskontosu denemesi, SEPET_ISKONTO, 2027-01-01, 2027-02-01, 10000.00, null).
-- Tetiklenen Kısıt: chk_kampanyalar_tip_oran (CHECK (kampanya_tipi = 'SEPET_ISKONTO') = (indirim_orani IS NOT NULL) kısıtı)

-- Not: Anadolu ile Marmara arasında M07 verisindeki SZL-2027-0001 sözleşmesi aktiftir ve fiyatta ilk sırada gelir. Özel fiyatı ve listeyi
--      deneyen Kontrol 1, 2, 3 ve 9 sözleşmeyi BEGIN ... ROLLBACK içinde geçici olarak kapatır, kalıcı değişiklik yapmaz.

-- Kontrol 1 (Tur4): fn_efektif_birim_fiyat: Anadolu -> Marmara, eldiven S, 100 adet, 2027-03-01: özel fiyat dönemi içinde (beklenen 13.00)
-- BEGIN;
-- UPDATE Cerceve_Sozlesmeler SET durum = 'SONA_ERDI' WHERE sozlesme_no = 'SZL-2027-0001';
-- SELECT fn_efektif_birim_fiyat((SELECT isletme_id FROM Isletmeler WHERE vergi_no = '1234567890'), (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '9876543210'), (SELECT varyant_id FROM Urun_Varyantlari WHERE sku = 'ELD-NTR-001-S'), (SELECT birim_id FROM Birimler WHERE kod = 'ADET'), 100, '2027-03-01');
-- ROLLBACK;
-- Sonuç: 13.00

-- Kontrol 2 (Tur4): Aynı alıcı, 2027-08-01: özel fiyat bitmiş, bayi listesinin 51-200 kademesi (beklenen 13.25)
-- BEGIN;
-- UPDATE Cerceve_Sozlesmeler SET durum = 'SONA_ERDI' WHERE sozlesme_no = 'SZL-2027-0001';
-- SELECT fn_efektif_birim_fiyat((SELECT isletme_id FROM Isletmeler WHERE vergi_no = '1234567890'), (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '9876543210'), (SELECT varyant_id FROM Urun_Varyantlari WHERE sku = 'ELD-NTR-001-S'), (SELECT birim_id FROM Birimler WHERE kod = 'ADET'), 100, '2027-08-01');
-- ROLLBACK;
-- Sonuç: 13.25

-- Kontrol 3 (Tur4): Aynı alıcı, 10 adet, 2027-08-01: 1-50 kademesi (beklenen 14.00)
-- BEGIN;
-- UPDATE Cerceve_Sozlesmeler SET durum = 'SONA_ERDI' WHERE sozlesme_no = 'SZL-2027-0001';
-- SELECT fn_efektif_birim_fiyat((SELECT isletme_id FROM Isletmeler WHERE vergi_no = '1234567890'), (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '9876543210'), (SELECT varyant_id FROM Urun_Varyantlari WHERE sku = 'ELD-NTR-001-S'), (SELECT birim_id FROM Birimler WHERE kod = 'ADET'), 10, '2027-08-01');
-- ROLLBACK;
-- Sonuç: 14.00

-- Kontrol 4 (Tur4): Anadolu -> Ege Lojistik, 300 adet: özel fiyatı yok, 201 ve üstü kademesi (beklenen 12.50)
-- SELECT fn_efektif_birim_fiyat((SELECT isletme_id FROM Isletmeler WHERE vergi_no = '1234567890'), (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '4567890123'), (SELECT varyant_id FROM Urun_Varyantlari WHERE sku = 'ELD-NTR-001-S'), (SELECT birim_id FROM Birimler WHERE kod = 'ADET'), 300, '2027-03-01');
-- Sonuç: 12.50

-- Kontrol 5 (Tur4): Anadolu -> Ege Lojistik, eldiven M (listede yok): varyantın liste fiyatı (beklenen 14.50)
-- SELECT fn_efektif_birim_fiyat((SELECT isletme_id FROM Isletmeler WHERE vergi_no = '1234567890'), (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '4567890123'), (SELECT varyant_id FROM Urun_Varyantlari WHERE sku = 'ELD-NTR-001-M'), (SELECT birim_id FROM Birimler WHERE kod = 'ADET'), 5, '2027-03-01');
-- Sonuç: 14.50

-- Kontrol 6 (Tur4): Aynı ürün KOLI biriminde: liste fiyatı x 1000 adet (beklenen 14500.00)
-- SELECT fn_efektif_birim_fiyat((SELECT isletme_id FROM Isletmeler WHERE vergi_no = '1234567890'), (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '4567890123'), (SELECT varyant_id FROM Urun_Varyantlari WHERE sku = 'ELD-NTR-001-M'), (SELECT birim_id FROM Birimler WHERE kod = 'KOLI'), 1, '2027-03-01');
-- Sonuç: 14500.00

-- Kontrol 7 (Tur4): Anadolu -> Marmara, eldiven S: M07 verisindeki aktif SZL-2027-0001 sözleşmesinin sabit fiyatı, 13.00 özel fiyattan önce gelir (beklenen 11.50)
-- SELECT fn_efektif_birim_fiyat((SELECT isletme_id FROM Isletmeler WHERE vergi_no = '1234567890'), (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '9876543210'), (SELECT varyant_id FROM Urun_Varyantlari WHERE sku = 'ELD-NTR-001-S'), (SELECT birim_id FROM Birimler WHERE kod = 'ADET'), 100, '2027-03-01');
-- Sonuç: 11.50

-- Kontrol 8 (Tur4): Anadolu -> Marmara, eldiven S, 1 KOLI: sözleşme fiyatı adet başına, koli için temel birimde bulunup çarpanla çevriliyor (beklenen 11500.00)
-- SELECT fn_efektif_birim_fiyat((SELECT isletme_id FROM Isletmeler WHERE vergi_no = '1234567890'), (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '9876543210'), (SELECT varyant_id FROM Urun_Varyantlari WHERE sku = 'ELD-NTR-001-S'), (SELECT birim_id FROM Birimler WHERE kod = 'KOLI'), 1, '2027-03-01');
-- Sonuç: 11500.00

-- Kontrol 9 (Tur4): Anadolu -> Marmara, eldiven S, 1 KOLI: özel fiyat 13,00/adet x 1000 (beklenen 13000.00)
-- BEGIN;
-- UPDATE Cerceve_Sozlesmeler SET durum = 'SONA_ERDI' WHERE sozlesme_no = 'SZL-2027-0001';
-- SELECT fn_efektif_birim_fiyat((SELECT isletme_id FROM Isletmeler WHERE vergi_no = '1234567890'), (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '9876543210'), (SELECT varyant_id FROM Urun_Varyantlari WHERE sku = 'ELD-NTR-001-S'), (SELECT birim_id FROM Birimler WHERE kod = 'KOLI'), 1, '2027-03-01');
-- ROLLBACK;
-- Sonuç: 13000.00

-- Kontrol 10 (Tur4): Anadolu -> Ege, eldiven S, 1 KOLI = 1000 adet: 201 ve üstü kademesi 12,50/adet x 1000 (beklenen 12500.00)
-- SELECT fn_efektif_birim_fiyat((SELECT isletme_id FROM Isletmeler WHERE vergi_no = '1234567890'), (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '4567890123'), (SELECT varyant_id FROM Urun_Varyantlari WHERE sku = 'ELD-NTR-001-S'), (SELECT birim_id FROM Birimler WHERE kod = 'KOLI'), 1, '2027-03-01');
-- Sonuç: 12500.00

