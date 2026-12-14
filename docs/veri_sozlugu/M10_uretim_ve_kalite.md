# M10 Üretim ve kalite  (M10)

**Sahibi:** Yoldas · **Tablo numaraları:** 69–73 · **Adet:** 5

Sütun satırı okuma: `PK` birincil anahtar, `FK→Tablo` yabancı anahtar, `UQ` benzersiz, `NOT NULL` boş olamaz, `CHECK(...)` koşul, `DEFAULT` varsayılan değer. İtalik satırlar tablo düzeyi kısıtlardır (ör. `UQ(a, b)`, bileşik FK, kısmi unique index).

## 69 · Receteler

*Amaç:* Ürün reçetesi (BOM) veya set/kit tanımı.

- `recete_id` SERIAL PK
- `mamul_varyant_id` INT FK→Urun_Varyantlari NOT NULL
- `kod` VARCHAR(30) NOT NULL UQ
- `versiyon` SMALLINT NOT NULL DEFAULT 1
- `standart_miktar` NUMERIC(12,3) NOT NULL DEFAULT 1 CHECK(>0)
- `aktif_mi` BOOLEAN NOT NULL DEFAULT TRUE
- *Tablo kısıtı:* UQ(mamul_varyant_id, versiyon)

## 70 · Recete_Bilesenleri

*Amaç:* Reçete bileşenleri (N:M ara tablo). Bileşenin mamulün kendisi olması tetikleyiciyle engellenir.

- `recete_id` INT PK FK→Receteler
- `bilesen_varyant_id` INT PK FK→Urun_Varyantlari
- `birim_id` SMALLINT FK→Birimler NOT NULL
- `miktar` NUMERIC(14,4) NOT NULL CHECK(>0)
- `fire_orani` NUMERIC(5,2) NOT NULL DEFAULT 0 CHECK(0..100)

## 71 · Uretim_Emirleri

*Amaç:* Üretim / set birleştirme emri. Sarf ve üretilen miktar stok hareketlerinden hesaplanır.

- `uretim_emri_id` SERIAL PK
- `recete_id` INT FK→Receteler NOT NULL
- `uretim_lokasyon_id` INT FK→Depo_Lokasyonlari NOT NULL
- `emir_no` VARCHAR(30) NOT NULL UQ
- `planlanan_miktar` NUMERIC(14,3) NOT NULL CHECK(>0)
- `sorumlu_id` INT FK→Kullanicilar NOT NULL
- `durum` VARCHAR(10) NOT NULL CHECK IN('PLANLANDI','BASLADI','TAMAMLANDI','IPTAL')
- `baslangic` TIMESTAMPTZ
- `bitis` TIMESTAMPTZ
- *Tablo kısıtı:* CHECK(bitis IS NULL OR bitis >= baslangic)

## 72 · Kalite_Kontrol_Kriterleri

*Amaç:* Kategori bazında kalite parametreleri (nem, pH, sterilite, ambalaj).

- `kriter_id` SERIAL PK
- `kategori_id` INT FK→Kategoriler NOT NULL
- `kod` VARCHAR(30) NOT NULL
- `ad` VARCHAR(100) NOT NULL
- `min_deger` NUMERIC(12,4)
- `max_deger` NUMERIC(12,4)
- `kritik_mi` BOOLEAN NOT NULL DEFAULT TRUE
- *Tablo kısıtı:* UQ(kategori_id, kod)
- *Tablo kısıtı:* CHECK(min_deger IS NULL OR max_deger IS NULL OR min_deger <= max_deger)

## 73 · Kalite_Kontrol_Kayitlari

*Amaç:* Lot bazında test sonucu; kritik kriterde red, lotu RED durumuna alır.

- `kontrol_id` SERIAL PK
- `lot_id` INT FK→Parti_Lotlar NOT NULL
- `kriter_id` INT FK→Kalite_Kontrol_Kriterleri NOT NULL
- `uzman_id` INT FK→Kullanicilar NOT NULL
- `olculen_deger` NUMERIC(12,4)
- `uygun_mu` BOOLEAN NOT NULL
- `kontrol_tarihi` TIMESTAMPTZ NOT NULL DEFAULT now()
- *Tablo kısıtı:* UQ(lot_id, kriter_id)
