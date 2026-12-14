-- Modül M9 Kısıt Doğrulama Denemeleri (Hatalı INSERT Senaryoları)
-- Sahibi: Yoldas
-- Ön koşul: db/kur.sql, M01-M02 verileri ve M09_lojistik_veri.sql yüklenmiş olmalıdır.
-- Not: Her hatalı INSERT tek tek çalıştırılmış, alınan PostgreSQL hata mesajı ve ilgili kısıt altına yorum olarak eklenmiştir.

-- Deneme 1 (Yo-11): 10 haneli TCKN ile şoför ekleme
-- INSERT INTO Soforler (isletme_id, ad, soyad, tckn) VALUES ((SELECT isletme_id FROM Isletmeler WHERE vergi_no = '4567890123'), 'Ali', 'Kaya', '1234567890');
-- Hata Mesajı: ERROR: new row for relation "soforler" violates check constraint "chk_soforler_tckn"
-- Detay: Failing row contains (3, 3, Ali, Kaya, 1234567890 , null).
-- Tetiklenen Kısıt: chk_soforler_tckn (CHECK tckn ~ '^[0-9]{11}$' kısıtı; CHAR(11) eksik haneyi boşlukla doldurur, boşluk rakam değildir)

-- Deneme 2 (Yo-11): Listede olmayan arac_tipi (MOTOSIKLET) ile araç ekleme
-- INSERT INTO Araclar (sahip_isletme_id, plaka, arac_tipi) VALUES ((SELECT isletme_id FROM Isletmeler WHERE vergi_no = '4567890123'), '35 HATA 01', 'MOTOSIKLET');
-- Hata Mesajı: ERROR: new row for relation "araclar" violates check constraint "chk_araclar_tip"
-- Detay: Failing row contains (4, 3, 35 HATA 01, null, MOTOSIKLET).
-- Tetiklenen Kısıt: chk_araclar_tip (CHECK arac_tipi IN ('PANELVAN','KAMYON','TIR','FRIGO') kısıtı)

-- Deneme 3 (Yo-11): Teslim tarihi çıkış tarihinden önce olan sevkiyat ekleme
-- INSERT INTO Sevkiyatlar (tasiyici_isletme_id, cikis_tarihi, teslim_tarihi, durum) VALUES ((SELECT isletme_id FROM Isletmeler WHERE vergi_no = '4567890123'), '2027-02-10 09:00:00+03', '2027-02-09 18:00:00+03', 'TESLIM');
-- Hata Mesajı: ERROR: new row for relation "sevkiyatlar" violates check constraint "chk_sevkiyatlar_tarih"
-- Detay: Failing row contains (3, 3, null, null, null, 2027-02-10 09:00:00+03, 2027-02-09 18:00:00+03, null, 0.00, TESLIM).
-- Tetiklenen Kısıt: chk_sevkiyatlar_tarih (CHECK teslim_tarihi IS NULL OR teslim_tarihi >= cikis_tarihi kısıtı)

-- Deneme 4 (Yo-11): Gönderen ile alıcının aynı işletme olduğu irsaliye ekleme
-- INSERT INTO Irsaliyeler (irsaliye_no, irsaliye_tipi, gonderen_isletme_id, alici_isletme_id, teslimat_adres_id, sevk_tarihi, durum) VALUES ('IRS-HATA-1', 'SEVK', (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '1234567890'), (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '1234567890'), (SELECT adres_id FROM Adresler WHERE baslik = 'Anadolu Tedarik Genel Merkez'), '2027-02-05 09:00:00+03', 'TASLAK');
-- Hata Mesajı: ERROR: new row for relation "irsaliyeler" violates check constraint "chk_irsaliyeler_gonderen_alici"
-- Detay: Failing row contains (3, IRS-HATA-1, null, SEVK, 1, 1, 1, null, 2027-02-05 09:00:00+03, TASLAK).
-- Tetiklenen Kısıt: chk_irsaliyeler_gonderen_alici (CHECK gonderen_isletme_id <> alici_isletme_id kısıtı)

-- Deneme 5 (Yo-11): Alıcısı Marmara Sağlık olan irsaliyeyi Anadolu Tedarik'in adresine kesme (bileşik FK)
-- INSERT INTO Irsaliyeler (irsaliye_no, irsaliye_tipi, gonderen_isletme_id, alici_isletme_id, teslimat_adres_id, sevk_tarihi, durum) VALUES ('IRS-HATA-2', 'SEVK', (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '1234567890'), (SELECT isletme_id FROM Isletmeler WHERE vergi_no = '9876543210'), (SELECT adres_id FROM Adresler WHERE baslik = 'Anadolu Tedarik Genel Merkez'), '2027-02-05 09:00:00+03', 'TASLAK');
-- Hata Mesajı: ERROR: insert or update on table "irsaliyeler" violates foreign key constraint "fk_irsaliyeler_teslimat_adres"
-- Detay: Key (teslimat_adres_id, alici_isletme_id)=(1, 2) is not present in table "adresler".
-- Tetiklenen Kısıt: fk_irsaliyeler_teslimat_adres (bileşik FOREIGN KEY (teslimat_adres_id, alici_isletme_id) → Adresler(adres_id, isletme_id))

-- Deneme 6 (Yo-11): 17 haneli SSCC ile paket ekleme
-- INSERT INTO Sevkiyat_Paketleri (sevkiyat_id, sscc, kap_tipi, brut_agirlik_kg) VALUES ((SELECT sevkiyat_id FROM Sevkiyatlar WHERE takip_no = 'EGE-2027-000101'), '00869123450000003', 'KOLI', 5.00);
-- Hata Mesajı: ERROR: new row for relation "sevkiyat_paketleri" violates check constraint "chk_sevkiyat_paketleri_sscc"
-- Detay: Failing row contains (3, 1, 00869123450000003 , KOLI, 5.00).
-- Tetiklenen Kısıt: chk_sevkiyat_paketleri_sscc (CHECK sscc ~ '^[0-9]{18}$' kısıtı)

-- Deneme 7 (Yo-11): Listede olmayan kap_tipi (CUVAL) ile paket ekleme
-- INSERT INTO Sevkiyat_Paketleri (sevkiyat_id, sscc, kap_tipi, brut_agirlik_kg) VALUES ((SELECT sevkiyat_id FROM Sevkiyatlar WHERE takip_no = 'EGE-2027-000101'), '008691234500000035', 'CUVAL', 5.00);
-- Hata Mesajı: ERROR: new row for relation "sevkiyat_paketleri" violates check constraint "chk_sevkiyat_paketleri_kap_tipi"
-- Detay: Failing row contains (4, 1, 008691234500000035, CUVAL, 5.00).
-- Tetiklenen Kısıt: chk_sevkiyat_paketleri_kap_tipi (CHECK kap_tipi IN ('KOLI','PALET','KONTEYNER') kısıtı)

-- Kontrol 1 (Yo-11): Çıkış tarihi boş, teslim tarihi dolu sevkiyat kabul ediliyor: NULL ile karşılaştırma NULL döner, CHECK yalnız FALSE olunca hata verir
-- INSERT INTO Sevkiyatlar (tasiyici_isletme_id, teslim_tarihi, durum) VALUES ((SELECT isletme_id FROM Isletmeler WHERE vergi_no = '4567890123'), '2027-03-01 10:00:00+03', 'TESLIM') RETURNING sevkiyat_id, cikis_tarihi, teslim_tarihi;
-- Sonuç: (3, NULL, 2027-03-01 10:00:00+03:00)

