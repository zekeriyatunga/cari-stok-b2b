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
