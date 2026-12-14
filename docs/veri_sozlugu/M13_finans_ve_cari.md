# M13 Finans ve cari  (M13)

**Sahibi:** Emin · **Tablo numaraları:** 84–94 · **Adet:** 11

Sütun satırı okuma: `PK` birincil anahtar, `FK→Tablo` yabancı anahtar, `UQ` benzersiz, `NOT NULL` boş olamaz, `CHECK(...)` koşul, `DEFAULT` varsayılan değer. İtalik satırlar tablo düzeyi kısıtlardır (ör. `UQ(a, b)`, bileşik FK, kısmi unique index).

## 84 · Odeme_Yontemleri

*Amaç:* Havale/EFT, nakit, kredi kartı, DBS, çek, senet, mahsup.

- `yontem_id` SMALLSERIAL PK
- `kod` VARCHAR(20) NOT NULL UQ
- `ad` VARCHAR(60) NOT NULL
- `cek_senet_gerektirir_mi` BOOLEAN NOT NULL DEFAULT FALSE
- `valor_gun` SMALLINT NOT NULL DEFAULT 0 CHECK(>=0)

## 85 · Banka_Hesaplari

*Amaç:* İşletmelerin banka hesapları; bakiye görünümle hesaplanır.

- `banka_hesap_id` SERIAL PK
- `isletme_id` INT FK→Isletmeler NOT NULL
- `banka_id` SMALLINT FK→Bankalar NOT NULL
- `para_birimi_id` SMALLINT FK→Para_Birimleri NOT NULL
- `iban` VARCHAR(34) NOT NULL UQ CHECK(~ '^[A-Z]{2}[0-9]{2}[A-Z0-9]{11,30}$')
- `hesap_tipi` VARCHAR(8) NOT NULL CHECK IN('VADESIZ','VADELI','DBS','POS')

## 86 · Kasalar

*Amaç:* Şube nakit kasaları; bakiye görünümle hesaplanır, eksiye düşmesi tetikleyiciyle engellenir.

- `kasa_id` SERIAL PK
- `sube_id` INT FK→Isletme_Subeleri NOT NULL
- `para_birimi_id` SMALLINT FK→Para_Birimleri NOT NULL
- `kod` VARCHAR(20) NOT NULL UQ
- `ad` VARCHAR(80) NOT NULL
- `sorumlu_id` INT FK→Kullanicilar

## 87 · Cek_Senetler

*Amaç:* Çek ve senet kartı. Kimin elinde olduğu ve durumu hareketlerden hesaplanır (tekrarlanan ciro zinciri ayrı tabloda).

- `cek_senet_id` SERIAL PK
- `evrak_tipi` VARCHAR(5) NOT NULL CHECK IN('CEK','SENET')
- `portfoy_no` VARCHAR(30) NOT NULL UQ
- `seri_no` VARCHAR(40) NOT NULL
- `banka_id` SMALLINT FK→Bankalar
- `kesideci_isletme_id` INT FK→Isletmeler NOT NULL
- `para_birimi_id` SMALLINT FK→Para_Birimleri NOT NULL
- `tutar` NUMERIC(15,2) NOT NULL CHECK(>0)
- `duzenleme_tarihi` DATE NOT NULL
- `vade_tarihi` DATE NOT NULL
- *Tablo kısıtı:* CHECK(vade_tarihi >= duzenleme_tarihi)
- *Tablo kısıtı:* CHECK(evrak_tipi <> 'CEK' OR banka_id IS NOT NULL)

## 88 · Odemeler

*Amaç:* İki firma arasındaki tahsilat/ödeme belgesi. Para hangi kasa veya bankadan çıktı/girdi bilgisi Hesap_Hareketleri'ndedir.

- `odeme_id` SERIAL PK
- `odeme_no` VARCHAR(30) NOT NULL UQ
- `odeyen_isletme_id` INT FK→Isletmeler NOT NULL
- `alan_isletme_id` INT FK→Isletmeler NOT NULL
- `yontem_id` SMALLINT FK→Odeme_Yontemleri NOT NULL
- `para_birimi_id` SMALLINT FK→Para_Birimleri NOT NULL
- `kur_degeri` NUMERIC(12,4) NOT NULL DEFAULT 1 CHECK(>0)
- `tutar` NUMERIC(15,2) NOT NULL CHECK(>0)
- `odeme_tarihi` DATE NOT NULL
- `dekont_no` VARCHAR(50)
- `durum` VARCHAR(10) NOT NULL DEFAULT 'ONAYLANDI' CHECK IN('ONAYLANDI','IPTAL')
- *Tablo kısıtı:* CHECK(odeyen_isletme_id <> alan_isletme_id)

## 89 · Cek_Senet_Hareketleri

*Amaç:* Çek/senedin el değiştirme zinciri (alındı, ciro, tahsile verildi, tahsil, karşılıksız). Alma ve ciro bir ödeme belgesine bağlanır.

- `hareket_id` SERIAL PK
- `cek_senet_id` INT FK→Cek_Senetler NOT NULL
- `islem_tipi` VARCHAR(12) NOT NULL CHECK IN('ALINDI','CIRO','TAHSILE','TAHSIL','KARSILIKSIZ','IADE')
- `devreden_isletme_id` INT FK→Isletmeler
- `devralan_isletme_id` INT FK→Isletmeler
- `odeme_id` INT FK→Odemeler
- `banka_hesap_id` INT FK→Banka_Hesaplari
- `islem_tarihi` DATE NOT NULL
- *Tablo kısıtı:* CHECK(islem_tipi NOT IN ('ALINDI','CIRO') OR odeme_id IS NOT NULL)

## 90 · Odeme_Kapatmalari

*Amaç:* Bir ödemenin hangi faturaları ne kadar kapattığı (N:M). Kapatma toplamı ödemeyi ve fatura kalanını aşamaz.

- `odeme_id` INT PK FK→Odemeler
- `fatura_id` INT PK FK→Faturalar
- `tutar` NUMERIC(15,2) NOT NULL CHECK(>0)

## 91 · Hesap_Hareketleri

*Amaç:* Kasa ve banka hesaplarındaki para giriş-çıkışları. Bir ödeme, ödeyenin hesabında CIKIS, alanın hesabında GIRIS üretir; virman ve masraf açıklamalı girilir.

- `hesap_hareket_id` BIGSERIAL PK
- `kasa_id` INT FK→Kasalar
- `banka_hesap_id` INT FK→Banka_Hesaplari
- `odeme_id` INT FK→Odemeler
- `yon` VARCHAR(5) NOT NULL CHECK IN('GIRIS','CIKIS')
- `tutar` NUMERIC(15,2) NOT NULL CHECK(>0)
- `islem_tarihi` DATE NOT NULL
- `aciklama` VARCHAR(200)
- *Tablo kısıtı:* CHECK(num_nonnulls(kasa_id, banka_hesap_id) = 1)
- *Tablo kısıtı:* CHECK(odeme_id IS NOT NULL OR aciklama IS NOT NULL)

## 92 · Cari_Hareketler

*Amaç:* Değiştirilemez cari defter. Satıcı (alacaklı) – alıcı (borçlu) çifti için borç veya alacak. UNIQUE kısıtları sayesinde bir belge cariye en fazla bir kez yazılır ve iptalde en fazla bir kez ters kayıtla geri alınır.

- `cari_hareket_id` BIGSERIAL PK
- `alacakli_isletme_id` INT FK→Isletmeler NOT NULL
- `borclu_isletme_id` INT FK→Isletmeler NOT NULL
- `fatura_id` INT FK→Faturalar
- `odeme_id` INT FK→Odemeler
- `ters_kayit_mi` BOOLEAN NOT NULL DEFAULT FALSE
- `para_birimi_id` SMALLINT FK→Para_Birimleri NOT NULL
- `borc_tutari` NUMERIC(15,2) NOT NULL DEFAULT 0 CHECK(>=0)
- `alacak_tutari` NUMERIC(15,2) NOT NULL DEFAULT 0 CHECK(>=0)
- `kur_degeri` NUMERIC(12,4) NOT NULL DEFAULT 1 CHECK(>0)
- `vade_tarihi` DATE
- `islem_tarihi` TIMESTAMPTZ NOT NULL DEFAULT now()
- *Tablo kısıtı:* CHECK(alacakli_isletme_id <> borclu_isletme_id)
- *Tablo kısıtı:* CHECK((borc_tutari > 0) <> (alacak_tutari > 0))
- *Tablo kısıtı:* CHECK(num_nonnulls(fatura_id, odeme_id) <= 1)  -- ikisi de boşsa açılış devri
- *Tablo kısıtı:* UQ(fatura_id, ters_kayit_mi)
- *Tablo kısıtı:* UQ(odeme_id, ters_kayit_mi)

## 93 · Cari_Risk_Limitleri

*Amaç:* Satıcının alıcıya tanıdığı kredi limiti; güncel risk görünümle hesaplanır, aşımda sipariş onayı engellenir.

- `risk_id` SERIAL PK
- `alacakli_isletme_id` INT FK→Isletmeler NOT NULL
- `borclu_isletme_id` INT FK→Isletmeler NOT NULL
- `para_birimi_id` SMALLINT FK→Para_Birimleri NOT NULL
- `acik_hesap_limiti` NUMERIC(16,2) NOT NULL DEFAULT 0 CHECK(>=0)
- `cek_senet_limiti` NUMERIC(16,2) NOT NULL DEFAULT 0 CHECK(>=0)
- `toplam_limit` NUMERIC(16,2) GENERATED (acik_hesap_limiti + cek_senet_limiti) STORED
- `siparis_engelle_mi` BOOLEAN NOT NULL DEFAULT TRUE
- *Tablo kısıtı:* UQ(alacakli_isletme_id, borclu_isletme_id)
- *Tablo kısıtı:* CHECK(alacakli_isletme_id <> borclu_isletme_id)

## 94 · Cari_Mutabakatlar

*Amaç:* Aylık cari bakiye ve BA/BS mutabakatı. Karşı tarafın bildirdiği değer saklanır, sistem değeri görünümden hesaplanıp karşılaştırılır.

- `mutabakat_id` SERIAL PK
- `alacakli_isletme_id` INT FK→Isletmeler NOT NULL
- `borclu_isletme_id` INT FK→Isletmeler NOT NULL
- `donem_yil` SMALLINT NOT NULL
- `donem_ay` SMALLINT NOT NULL CHECK(1..12)
- `tip` VARCHAR(5) NOT NULL CHECK IN('CARI','BA','BS')
- `karsi_taraf_bakiyesi` NUMERIC(16,2) NOT NULL
- `karsi_taraf_belge_adedi` INT CHECK(>=0)
- `durum` VARCHAR(10) NOT NULL CHECK IN('BEKLIYOR','MUTABIK','ITIRAZ')
- *Tablo kısıtı:* UQ(alacakli_isletme_id, borclu_isletme_id, donem_yil, donem_ay, tip)
- *Tablo kısıtı:* CHECK(alacakli_isletme_id <> borclu_isletme_id)
