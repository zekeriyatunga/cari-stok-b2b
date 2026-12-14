-- Modül M3 Kısıt Doğrulama Denemeleri (Hatalı INSERT Senaryoları)
-- Sahibi: Zekeriya

-- Deneme 1: Aynı rol kodunu ikinci kez ekleme -> roller_kod_key UNIQUE hatası
-- INSERT INTO Roller (kod, ad) VALUES ('SUPER_ADMIN', 'Mükerrer Admin');
-- Hata: ERROR: duplicate key value violates unique constraint "roller_kod_key"

-- Deneme 2: Aynı kullanıcı adını ikinci kez ekleme -> kullanicilar_kullanici_adi_key UNIQUE hatası
-- INSERT INTO Kullanicilar (isletme_id, kullanici_adi, email, sifre_hash, ad, soyad)
-- VALUES ((SELECT isletme_id FROM Isletmeler LIMIT 1), 'zekeriya.admin', 'farkli@ornek.com', 'hash', 'Test', 'Kullanıcı');
-- Hata: ERROR: duplicate key value violates unique constraint "kullanicilar_kullanici_adi_key"

-- Deneme 3: Var olmayan işletmeye kullanıcı ekleme -> kullanicilar_isletme_id_fkey FOREIGN KEY hatası
-- INSERT INTO Kullanicilar (isletme_id, kullanici_adi, email, sifre_hash, ad, soyad)
-- VALUES (99999, 'hayali.kullanici', 'hayali@ornek.com', 'hash', 'Hayali', 'Kişi');
-- Hata: ERROR: insert or update on table "kullanicilar" violates foreign key constraint "kullanicilar_isletme_id_fkey"

-- fn_kimlik_dogrula denemeleri
-- Ön koşul: db/04_fonksiyon_trigger/fn_kimlik_dogrula.sql ve M03_rbac_veri.sql yüklenmiş olmalıdır.
-- Not: Başarısız girişte hata mesajı çıkmaz, fonksiyon 0 satır döndürür ve son_giris değişmez.

-- Deneme 4: Doğru kullanıcı adı ve şifre -> giriş başarılı, son_giris güncellenir
-- SELECT * FROM fn_kimlik_dogrula('zekeriya.admin', 'Admin.Dev.2027');
-- Sonuç: 1 satır (Zekeriya, Tunga, {SUPER_ADMIN})

-- Deneme 5: Yanlış şifre
-- SELECT * FROM fn_kimlik_dogrula('zekeriya.admin', 'YanlisSifre');
-- Sonuç: 0 satır

-- Deneme 6: Olmayan kullanıcı -> yanlış şifreyle aynı sonuç, hangisi olduğu anlaşılmaz
-- SELECT * FROM fn_kimlik_dogrula('olmayan.kullanici', 'Admin.Dev.2027');
-- Sonuç: 0 satır

-- Deneme 7: Şifre doğru ama kullanıcı pasif (ROLLBACK ile geri alınır)
-- BEGIN;
-- UPDATE Kullanicilar SET aktif_mi = FALSE WHERE kullanici_adi = 'marmara.satinalma';
-- SELECT * FROM fn_kimlik_dogrula('marmara.satinalma', 'Satinalma.Dev.2027');
-- ROLLBACK;
-- Sonuç: 0 satır

-- Deneme 8: EXECUTE yetkisi verilmemiş rol fonksiyonu çağıramaz (ROLLBACK ile geri alınır)
-- BEGIN;
-- CREATE ROLE deneme_yetkisiz;
-- SET LOCAL ROLE deneme_yetkisiz;
-- SELECT * FROM fn_kimlik_dogrula('zekeriya.admin', 'Admin.Dev.2027');
-- ROLLBACK;
-- Hata: ERROR: permission denied for function fn_kimlik_dogrula
