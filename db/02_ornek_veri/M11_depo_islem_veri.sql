-- Modül M11 Örnek Verileri: Depo İşlemleri (74, 76)
-- Sahibi: Yoldas
-- Ön koşul: db/kur.sql, M01-M03 verileri ve M06_depo_veri.sql yüklenmiş olmalıdır.
-- Not: Kimlik (PK) sütunlarına değer verilmez, otomatik artar. Depolar Anadolu Tedarik'in DEP-MRK-01 ve DEP-SOG-01 depolarıdır.

-- 1. Depo_Transferleri (74) — merkezden soğuk depoya bir talep, soğuk depodan merkeze onaylanmış bir transfer
INSERT INTO Depo_Transferleri (transfer_no, kaynak_depo_id, hedef_depo_id, talep_eden_id, onaylayan_id, durum, talep_tarihi) VALUES
    ('TRF-2027-0001', (SELECT depo_id FROM Depolar WHERE kod = 'DEP-MRK-01'), (SELECT depo_id FROM Depolar WHERE kod = 'DEP-SOG-01'), (SELECT kullanici_id FROM Kullanicilar WHERE kullanici_adi = 'zekeriya.admin'), NULL, 'TALEP', '2027-01-05 09:00:00+03'),
    ('TRF-2027-0002', (SELECT depo_id FROM Depolar WHERE kod = 'DEP-SOG-01'), (SELECT depo_id FROM Depolar WHERE kod = 'DEP-MRK-01'), (SELECT kullanici_id FROM Kullanicilar WHERE kullanici_adi = 'zekeriya.admin'), (SELECT kullanici_id FROM Kullanicilar WHERE kullanici_adi = 'zekeriya.admin'), 'ONAY', '2027-01-08 11:15:00+03');

-- 2. Stok_Sayimlari (76) — merkez depoda onaylanmış açılış sayımı, soğuk depoda açık bir spot sayım
INSERT INTO Stok_Sayimlari (sayim_no, depo_id, sayim_tipi, sorumlu_id, baslangic, durum) VALUES
    ('SAY-2027-0001', (SELECT depo_id FROM Depolar WHERE kod = 'DEP-MRK-01'), 'ACILIS', (SELECT kullanici_id FROM Kullanicilar WHERE kullanici_adi = 'zekeriya.admin'), '2027-01-02 08:00:00+03', 'ONAYLANDI'),
    ('SAY-2027-0002', (SELECT depo_id FROM Depolar WHERE kod = 'DEP-SOG-01'), 'SPOT', (SELECT kullanici_id FROM Kullanicilar WHERE kullanici_adi = 'zekeriya.admin'), '2027-01-10 14:00:00+03', 'ACIK');
