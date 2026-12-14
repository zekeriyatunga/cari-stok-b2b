# M2 İşletme, şube ve adres  (M02)

**Sahibi:** Zekeriya · **Tablo numaraları:** 09–14 · **Adet:** 6

Sütun satırı okuma: `PK` birincil anahtar, `FK→Tablo` yabancı anahtar, `UQ` benzersiz, `NOT NULL` boş olamaz, `CHECK(...)` koşul, `DEFAULT` varsayılan değer. İtalik satırlar tablo düzeyi kısıtlardır (ör. `UQ(a, b)`, bileşik FK, kısmi unique index).

## 09 · Isletme_Tipleri

*Amaç:* Üretici, distribütör, bayi, kurumsal alıcı, lojistik firması gibi roller.

- `tip_id` SMALLSERIAL PK
- `kod` VARCHAR(20) NOT NULL UQ
- `ad` VARCHAR(60) NOT NULL

## 10 · Isletmeler

*Amaç:* Tüm ticari taraflar (cari kartlar). Sistemi kullanan firmalar ile yalnızca cari kart olarak tanımlı dış firmalar aynı tabloda, platform_kullanicisi_mi ile ayrılır.

- `isletme_id` SERIAL PK
- `vergi_no` VARCHAR(11) NOT NULL UQ CHECK(~ '^[0-9]{10,11}$')
- `vergi_dairesi_id` INT FK→Vergi_Daireleri NOT NULL
- `ana_sektor_id` SMALLINT FK→Sektorler
- `mersis_no` CHAR(16) UQ
- `unvan` VARCHAR(200) NOT NULL
- `kisa_ad` VARCHAR(60)
- `e_fatura_mukellefi_mi` BOOLEAN NOT NULL DEFAULT FALSE
- `platform_kullanicisi_mi` BOOLEAN NOT NULL DEFAULT FALSE
- `aktif_mi` BOOLEAN NOT NULL DEFAULT TRUE

## 11 · Isletme_Tip_Atamalari

*Amaç:* N:M ara tablo. Bir firma aynı anda hem alıcı hem satıcı (ör. bayi + distribütör) olabilir.

- `isletme_id` INT PK FK→Isletmeler
- `tip_id` SMALLINT PK FK→Isletme_Tipleri

## 12 · Adresler

*Amaç:* İşletmelerin fatura, sevk ve şube adresleri. (adres_id, isletme_id) çifti, adresin doğru firmaya ait olduğunu bileşik FK ile garanti etmek için benzersizdir.

- `adres_id` SERIAL PK
- `isletme_id` INT FK→Isletmeler NOT NULL
- `ilce_id` INT FK→Ilceler NOT NULL
- `adres_tipi` VARCHAR(10) NOT NULL CHECK IN('MERKEZ','FATURA','SEVK','SUBE')
- `baslik` VARCHAR(80)
- `acik_adres` VARCHAR(250) NOT NULL
- `posta_kodu` VARCHAR(10)
- *Tablo kısıtı:* UQ(adres_id, isletme_id)  -- bileşik FK hedefi

## 13 · Isletme_Subeleri

*Amaç:* Fiziksel lokasyonlar (merkez, mağaza, şantiye, depo sahası). Şubenin adresi bileşik FK sayesinde yalnızca kendi firmasının adresi olabilir.

- `sube_id` SERIAL PK
- `isletme_id` INT FK→Isletmeler NOT NULL
- `adres_id` INT NOT NULL
- `sube_kodu` VARCHAR(20) NOT NULL
- `ad` VARCHAR(120) NOT NULL
- `merkez_mi` BOOLEAN NOT NULL DEFAULT FALSE
- *Tablo kısıtı:* UQ(isletme_id, sube_kodu)
- *Tablo kısıtı:* FK(adres_id, isletme_id) -> Adresler(adres_id, isletme_id)
- *Tablo kısıtı:* UNIQUE INDEX (isletme_id) WHERE merkez_mi  -- tek merkez

## 14 · Isletme_Yetkilileri

*Amaç:* Firmaların satın alma, finans ve depo muhatapları; sisteme giriş yapmayan kişilerdir.

- `yetkili_id` SERIAL PK
- `isletme_id` INT FK→Isletmeler NOT NULL
- `ad` VARCHAR(60) NOT NULL
- `soyad` VARCHAR(60) NOT NULL
- `departman` VARCHAR(80)
- `telefon` VARCHAR(20) NOT NULL
- `email` VARCHAR(120)
- `imza_yetkilisi_mi` BOOLEAN NOT NULL DEFAULT FALSE
- `birincil_mi` BOOLEAN NOT NULL DEFAULT FALSE
- *Tablo kısıtı:* UNIQUE INDEX (isletme_id) WHERE birincil_mi
