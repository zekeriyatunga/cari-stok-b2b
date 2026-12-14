# M12 Fatura ve iade  (M12)

**Sahibi:** Emin · **Tablo numaraları:** 79–83 · **Adet:** 5

Sütun satırı okuma: `PK` birincil anahtar, `FK→Tablo` yabancı anahtar, `UQ` benzersiz, `NOT NULL` boş olamaz, `CHECK(...)` koşul, `DEFAULT` varsayılan değer. İtalik satırlar tablo düzeyi kısıtlardır (ör. `UQ(a, b)`, bileşik FK, kısmi unique index).

## 79 · Faturalar

*Amaç:* Resmi fatura. Taslak olarak oluşur, kalemler eklendikten sonra ONAYLANDI durumuna geçince cari kayıt tek seferde açılır.

- `fatura_id` SERIAL PK
- `fatura_no` VARCHAR(30) NOT NULL UQ
- `ettn` UUID UQ
- `fatura_tipi` VARCHAR(12) NOT NULL CHECK IN('SATIS','IADE','FIYAT_FARKI','KUR_FARKI')
- `senaryo` VARCHAR(10) NOT NULL CHECK IN('TEMEL','TICARI','E_ARSIV','IHRACAT')
- `duzenleyen_isletme_id` INT FK→Isletmeler NOT NULL
- `alici_isletme_id` INT FK→Isletmeler NOT NULL
- `fatura_adres_id` INT NOT NULL
- `para_birimi_id` SMALLINT FK→Para_Birimleri NOT NULL
- `kur_degeri` NUMERIC(12,4) NOT NULL DEFAULT 1 CHECK(>0)
- `kesim_tarihi` DATE NOT NULL
- `vade_tarihi` DATE NOT NULL
- `genel_toplam` NUMERIC(15,2) NOT NULL DEFAULT 0  -- istisna (a)
- `durum` VARCHAR(10) NOT NULL DEFAULT 'TASLAK' CHECK IN('TASLAK','ONAYLANDI','IPTAL')
- *Tablo kısıtı:* CHECK(vade_tarihi >= kesim_tarihi)
- *Tablo kısıtı:* CHECK(duzenleyen_isletme_id <> alici_isletme_id)
- *Tablo kısıtı:* FK(fatura_adres_id, alici_isletme_id) -> Adresler(adres_id, isletme_id)

## 80 · Fatura_Detaylari

*Amaç:* Mal satırı irsaliye kalemine bağlanır (ürün ve birim oradan gelir); fiyat farkı / hizmet satırı açıklamalıdır. Birden çok irsaliye tek faturada birleşebilir.

- `fatura_detay_id` SERIAL PK
- `fatura_id` INT FK→Faturalar NOT NULL
- `irsaliye_detay_id` INT FK→Irsaliye_Detaylari
- `aciklama` VARCHAR(200)
- `miktar` NUMERIC(14,3) NOT NULL CHECK(>0)
- `birim_fiyat` NUMERIC(15,2) NOT NULL CHECK(>=0)
- `iskonto_orani` NUMERIC(5,2) NOT NULL DEFAULT 0 CHECK(0..100)
- `kdv_orani` NUMERIC(5,2) NOT NULL
- `tevkifat_orani` NUMERIC(5,2) NOT NULL DEFAULT 0 CHECK(0..100)
- *Tablo kısıtı:* CHECK(num_nonnulls(irsaliye_detay_id, aciklama) = 1)

## 81 · Iade_Nedenleri

*Amaç:* Hasarlı ürün, yanlış sevk, SKT, kalite reddi gibi iade nedenleri.

- `neden_id` SMALLSERIAL PK
- `kod` VARCHAR(20) NOT NULL UQ
- `ad` VARCHAR(100) NOT NULL
- `kusurlu_mal_mi` BOOLEAN NOT NULL DEFAULT FALSE

## 82 · Iade_Talepleri

*Amaç:* İade yetkilendirme (RMA). Taraflar asıl faturadan bulunur; iade faturası oluşunca bağlanır.

- `iade_id` SERIAL PK
- `iade_no` VARCHAR(30) NOT NULL UQ
- `fatura_id` INT FK→Faturalar NOT NULL
- `iade_fatura_id` INT FK→Faturalar
- `talep_eden_id` INT FK→Kullanicilar NOT NULL
- `onaylayan_id` INT FK→Kullanicilar
- `talep_tarihi` TIMESTAMPTZ NOT NULL DEFAULT now()
- `aksiyon` VARCHAR(10) NOT NULL CHECK IN('ALACAK','DEGISIM','ONARIM')
- `durum` VARCHAR(10) NOT NULL CHECK IN('TALEP','ONAY','MAL_KABUL','KAPANDI','RED')
- *Tablo kısıtı:* CHECK(iade_fatura_id IS NULL OR iade_fatura_id <> fatura_id)

## 83 · Iade_Detaylari

*Amaç:* İade kalemi; hangi fatura satırının iade edildiğini gösterir. Ürün, lot ve fiyat bu satırdan bulunur; miktar faturalananı aşamaz.

- `iade_detay_id` SERIAL PK
- `iade_id` INT FK→Iade_Talepleri NOT NULL
- `fatura_detay_id` INT FK→Fatura_Detaylari NOT NULL
- `neden_id` SMALLINT FK→Iade_Nedenleri NOT NULL
- `seri_id` INT FK→Seri_Numaralari
- `miktar` NUMERIC(14,3) NOT NULL CHECK(>0)
- `iade_irsaliye_detay_id` INT FK→Irsaliye_Detaylari
- `karar` VARCHAR(10) CHECK IN('SAGLAM','KARANTINA','HURDA','TEDARIKCI')
