# M7 Teklif ve sözleşme  (M07)

**Sahibi:** Zekeriya · **Tablo numaraları:** 48–54 · **Adet:** 7

Sütun satırı okuma: `PK` birincil anahtar, `FK→Tablo` yabancı anahtar, `UQ` benzersiz, `NOT NULL` boş olamaz, `CHECK(...)` koşul, `DEFAULT` varsayılan değer. İtalik satırlar tablo düzeyi kısıtlardır (ör. `UQ(a, b)`, bileşik FK, kısmi unique index).

## 48 · Teklif_Talepleri

*Amaç:* Alıcının tedarikçilerden fiyat topladığı teklif talebi (RFQ / ihale dosyası).

- `rfq_id` SERIAL PK
- `alici_isletme_id` INT FK→Isletmeler NOT NULL
- `olusturan_id` INT FK→Kullanicilar NOT NULL
- `rfq_no` VARCHAR(30) NOT NULL UQ
- `baslik` VARCHAR(150) NOT NULL
- `usul` VARCHAR(12) NOT NULL CHECK IN('ACIK','DAVETLI','DOGRUDAN')
- `son_teklif_tarihi` TIMESTAMPTZ NOT NULL
- `durum` VARCHAR(10) NOT NULL CHECK IN('ACIK','KAPANDI','IPTAL')
- *Tablo kısıtı:* UQ(rfq_id, alici_isletme_id)  -- bileşik FK hedefi

## 49 · Teklif_Talep_Kalemleri

*Amaç:* Talep edilen kalemler. Alıcı varyant değil ürün ister; satıcı teklifte somut varyant önerir.

- `rfq_kalem_id` SERIAL PK
- `rfq_id` INT FK→Teklif_Talepleri NOT NULL
- `urun_id` INT FK→Urunler NOT NULL
- `birim_id` SMALLINT FK→Birimler NOT NULL
- `miktar` NUMERIC(14,3) NOT NULL CHECK(>0)
- `hedef_birim_fiyat` NUMERIC(15,2) CHECK(>0)
- `teknik_sartname` TEXT

## 50 · Teklif_Talep_Davetleri

*Amaç:* Davetli ihalede teklif verebilecek tedarikçiler (N:M ara tablo).

- `rfq_id` INT PK FK→Teklif_Talepleri
- `satici_isletme_id` INT PK FK→Isletmeler
- `davet_tarihi` TIMESTAMPTZ NOT NULL DEFAULT now()

## 51 · Teklifler

*Amaç:* Satıcının resmi fiyat teklifi; revizyonlu. RFQ'ya bağlıysa alıcının RFQ sahibiyle aynı olduğunu bileşik FK garanti eder.

- `teklif_id` SERIAL PK
- `rfq_id` INT
- `alici_isletme_id` INT FK→Isletmeler NOT NULL
- `satici_isletme_id` INT FK→Isletmeler NOT NULL
- `para_birimi_id` SMALLINT FK→Para_Birimleri NOT NULL
- `teklif_no` VARCHAR(30) NOT NULL
- `revizyon_no` SMALLINT NOT NULL DEFAULT 1
- `kur_degeri` NUMERIC(12,4) NOT NULL DEFAULT 1 CHECK(>0)
- `gecerlilik_bitis` DATE NOT NULL
- `odeme_vadesi_gun` SMALLINT NOT NULL DEFAULT 0 CHECK(>=0)
- `genel_toplam` NUMERIC(15,2) NOT NULL DEFAULT 0  -- istisna (a)
- `durum` VARCHAR(10) NOT NULL CHECK IN('TASLAK','GONDERILDI','KABUL','RED','SIPARIS')
- *Tablo kısıtı:* UQ(teklif_no, revizyon_no)
- *Tablo kısıtı:* CHECK(alici_isletme_id <> satici_isletme_id)
- *Tablo kısıtı:* FK(rfq_id, alici_isletme_id) -> Teklif_Talepleri(rfq_id, alici_isletme_id)

## 52 · Teklif_Detaylari

*Amaç:* Teklif kalemleri. Fiyat ve KDV oranı teklif anındaki değer olarak saklanır.

- `teklif_detay_id` SERIAL PK
- `teklif_id` INT FK→Teklifler NOT NULL
- `rfq_kalem_id` INT FK→Teklif_Talep_Kalemleri
- `varyant_id` INT FK→Urun_Varyantlari NOT NULL
- `birim_id` SMALLINT FK→Birimler NOT NULL
- `miktar` NUMERIC(14,3) NOT NULL CHECK(>0)
- `birim_fiyat` NUMERIC(15,2) NOT NULL CHECK(>=0)
- `iskonto_orani` NUMERIC(5,2) NOT NULL DEFAULT 0 CHECK(0..100)
- `kdv_orani` NUMERIC(5,2) NOT NULL  -- anlık görüntü
- `teslim_suresi_gun` SMALLINT CHECK(>=0)

## 53 · Cerceve_Sozlesmeler

*Amaç:* Yıllık tedarik, bayilik ve ihale kontratları.

- `sozlesme_id` SERIAL PK
- `satici_isletme_id` INT FK→Isletmeler NOT NULL
- `alici_isletme_id` INT FK→Isletmeler NOT NULL
- `para_birimi_id` SMALLINT FK→Para_Birimleri NOT NULL
- `sozlesme_no` VARCHAR(30) NOT NULL UQ
- `tip` VARCHAR(12) NOT NULL CHECK IN('YILLIK','BAYILIK','KONSINYE','IHALE')
- `baslangic` DATE NOT NULL
- `bitis` DATE NOT NULL
- `odeme_vadesi_gun` SMALLINT NOT NULL CHECK(>=0)
- `durum` VARCHAR(10) NOT NULL CHECK IN('TASLAK','AKTIF','SONA_ERDI','FESIH')
- *Tablo kısıtı:* CHECK(bitis > baslangic)
- *Tablo kısıtı:* CHECK(satici_isletme_id <> alici_isletme_id)

## 54 · Sozlesme_Kalemleri

*Amaç:* Sözleşmede fiyatı sabitlenen ürünler ve taahhüt miktarı. Gerçekleşen miktar siparişlerden görünümle hesaplanır.

- `sozlesme_id` INT PK FK→Cerceve_Sozlesmeler
- `varyant_id` INT PK FK→Urun_Varyantlari
- `birim_id` SMALLINT FK→Birimler NOT NULL
- `taahhut_miktar` NUMERIC(14,3) NOT NULL CHECK(>0)
- `sabit_birim_fiyat` NUMERIC(15,2) NOT NULL CHECK(>0)
