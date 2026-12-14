# M5 Fiyat ve kampanya  (M05)

**Sahibi:** Yoldas · **Tablo numaraları:** 33–38 · **Adet:** 6

Sütun satırı okuma: `PK` birincil anahtar, `FK→Tablo` yabancı anahtar, `UQ` benzersiz, `NOT NULL` boş olamaz, `CHECK(...)` koşul, `DEFAULT` varsayılan değer. İtalik satırlar tablo düzeyi kısıtlardır (ör. `UQ(a, b)`, bileşik FK, kısmi unique index).

## 33 · Fiyat_Listeleri

*Amaç:* Bayi, kurumsal, ihracat gibi fiyat listeleri.

- `fiyat_listesi_id` SERIAL PK
- `satici_isletme_id` INT FK→Isletmeler NOT NULL
- `para_birimi_id` SMALLINT FK→Para_Birimleri NOT NULL
- `kod` VARCHAR(30) NOT NULL
- `ad` VARCHAR(100) NOT NULL
- `baslangic` DATE NOT NULL
- `bitis` DATE
- *Tablo kısıtı:* UQ(satici_isletme_id, kod)
- *Tablo kısıtı:* CHECK(bitis IS NULL OR bitis >= baslangic)

## 34 · Fiyat_Listesi_Kalemleri

*Amaç:* Kademeli miktar fiyatları (1–50, 51–200, 200+). Çakışan miktar aralığı EXCLUDE kısıtıyla engellenir.

- `kalem_id` SERIAL PK
- `fiyat_listesi_id` INT FK→Fiyat_Listeleri NOT NULL
- `varyant_id` INT FK→Urun_Varyantlari NOT NULL
- `birim_id` SMALLINT FK→Birimler NOT NULL
- `min_miktar` NUMERIC(12,3) NOT NULL DEFAULT 1 CHECK(>0)
- `max_miktar` NUMERIC(12,3) CHECK(> min_miktar)
- `birim_fiyat` NUMERIC(15,2) NOT NULL CHECK(>0)
- *Tablo kısıtı:* EXCLUDE USING gist (fiyat_listesi_id WITH =, varyant_id WITH =, birim_id WITH =, numrange(min_miktar, max_miktar) WITH &&)

## 35 · Fiyat_Listesi_Musterileri

*Amaç:* Hangi alıcının hangi fiyat listesinden alım yaptığını tutan N:M ara tablo.

- `fiyat_listesi_id` INT PK FK→Fiyat_Listeleri
- `alici_isletme_id` INT PK FK→Isletmeler
- `oncelik` SMALLINT NOT NULL DEFAULT 1

## 36 · Musteri_Ozel_Fiyatlar

*Amaç:* Belirli bir alıcıya tanımlı net fiyat. Aynı alıcı-ürün için çakışan dönemde iki fiyat tanımlanamaz.

- `ozel_fiyat_id` SERIAL PK
- `satici_isletme_id` INT FK→Isletmeler NOT NULL
- `alici_isletme_id` INT FK→Isletmeler NOT NULL
- `varyant_id` INT FK→Urun_Varyantlari NOT NULL
- `birim_id` SMALLINT FK→Birimler NOT NULL
- `para_birimi_id` SMALLINT FK→Para_Birimleri NOT NULL
- `ozel_fiyat` NUMERIC(15,2) NOT NULL CHECK(>0)
- `baslangic` DATE NOT NULL
- `bitis` DATE
- *Tablo kısıtı:* CHECK(satici_isletme_id <> alici_isletme_id)
- *Tablo kısıtı:* EXCLUDE USING gist (satici_isletme_id WITH =, alici_isletme_id WITH =, varyant_id WITH =, birim_id WITH =, daterange(baslangic, bitis, '[]') WITH &&)

## 37 · Kampanyalar

*Amaç:* Satıcı kampanyaları. Sepet iskontosu oran ile, mal fazlası kampanyası kalemleri ile tanımlanır.

- `kampanya_id` SERIAL PK
- `satici_isletme_id` INT FK→Isletmeler NOT NULL
- `kod` VARCHAR(30) NOT NULL UQ
- `ad` VARCHAR(120) NOT NULL
- `kampanya_tipi` VARCHAR(15) NOT NULL CHECK IN('MAL_FAZLASI','SEPET_ISKONTO')
- `baslangic` DATE NOT NULL
- `bitis` DATE NOT NULL
- `min_sepet_tutari` NUMERIC(15,2) CHECK(>=0)
- `indirim_orani` NUMERIC(5,2) CHECK(0..100)
- *Tablo kısıtı:* CHECK(bitis >= baslangic)
- *Tablo kısıtı:* CHECK((kampanya_tipi = 'SEPET_ISKONTO') = (indirim_orani IS NOT NULL))

## 38 · Kampanya_Kalemleri

*Amaç:* '10 koli alana 1 koli bedelsiz' kuralının sayısal karşılığı (metin yerine iki sayı).

- `kampanya_id` INT PK FK→Kampanyalar
- `varyant_id` INT PK FK→Urun_Varyantlari
- `al_miktar` NUMERIC(12,3) NOT NULL CHECK(>0)
- `bedelsiz_miktar` NUMERIC(12,3) NOT NULL CHECK(>0)
