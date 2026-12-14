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

