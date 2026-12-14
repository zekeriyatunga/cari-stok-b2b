# M6 Depo yapısı ve envanter  (M06)

**Sahibi:** Bugra · **Tablo numaraları:** 39–47 · **Adet:** 9

Sütun satırı okuma: `PK` birincil anahtar, `FK→Tablo` yabancı anahtar, `UQ` benzersiz, `NOT NULL` boş olamaz, `CHECK(...)` koşul, `DEFAULT` varsayılan değer. İtalik satırlar tablo düzeyi kısıtlardır (ör. `UQ(a, b)`, bileşik FK, kısmi unique index).

## 39 · Depolar

*Amaç:* Depolar bir şubeye (fiziksel lokasyona) bağlıdır; işletme ve adres şube üzerinden bulunur.

- `depo_id` SERIAL PK
- `sube_id` INT FK→Isletme_Subeleri NOT NULL
- `kod` VARCHAR(30) NOT NULL UQ
- `ad` VARCHAR(100) NOT NULL
- `depo_tipi` VARCHAR(12) NOT NULL CHECK IN('ANA','SUBE','SOGUK','KARANTINA','KONSINYE','HURDA')
- `min_sicaklik_c` NUMERIC(5,2)
- `max_sicaklik_c` NUMERIC(5,2)
- *Tablo kısıtı:* CHECK(min_sicaklik_c IS NULL OR max_sicaklik_c IS NULL OR min_sicaklik_c < max_sicaklik_c)

## 40 · Depo_Bolgeleri

*Amaç:* Depo içi fonksiyonel alanlar.

- `bolge_id` SERIAL PK
- `depo_id` INT FK→Depolar NOT NULL
- `kod` VARCHAR(20) NOT NULL
- `bolge_tipi` VARCHAR(12) NOT NULL CHECK IN('MAL_KABUL','RAF','TOPLAMA','SOGUK','TEHLIKELI','SEVK')
- *Tablo kısıtı:* UQ(depo_id, kod)

## 41 · Depo_Lokasyonlari

*Amaç:* Raf gözü adresi (A-03-02-04). Stok her zaman bir lokasyonda tutulur; her depoda en az bir 'GENEL' lokasyon bulunur.

- `lokasyon_id` SERIAL PK
- `bolge_id` INT FK→Depo_Bolgeleri NOT NULL
- `koridor` VARCHAR(5) NOT NULL
- `raf` VARCHAR(5) NOT NULL
- `kat` VARCHAR(5) NOT NULL
- `goz` VARCHAR(5) NOT NULL
- `barkod` VARCHAR(40) NOT NULL UQ
- `aktif_mi` BOOLEAN NOT NULL DEFAULT TRUE
- *Tablo kısıtı:* UQ(bolge_id, koridor, raf, kat, goz)

## 42 · Depo_Urun_Parametreleri

*Amaç:* Depo-ürün bazında kritik stok seviyesi ve yeniden sipariş miktarı (lot veya raf seviyesinde değil).

- `depo_id` INT PK FK→Depolar
- `varyant_id` INT PK FK→Urun_Varyantlari
- `min_stok` NUMERIC(14,3) NOT NULL DEFAULT 0 CHECK(>=0)
- `max_stok` NUMERIC(14,3) CHECK(>= min_stok)
- `yeniden_siparis_miktari` NUMERIC(14,3) CHECK(>0)

## 43 · Hareket_Tipleri

*Amaç:* ALIS_GIRIS(+), SATIS_CIKIS(−), IADE_GIRIS(+), IADE_CIKIS(−), TRANSFER_CIKIS(−), TRANSFER_GIRIS(+), SAYIM_FAZLA(+), SAYIM_EKSIK(−), URETIM_SARF(−), URETIM_GIRIS(+). Transfer iki ayrı hareketle yazılır.

- `hareket_tipi_id` SMALLSERIAL PK
- `kod` VARCHAR(20) NOT NULL UQ
- `ad` VARCHAR(60) NOT NULL
- `yon` SMALLINT NOT NULL CHECK IN(-1, 1)

## 44 · Parti_Lotlar

*Amaç:* Parti/lot ve son kullanma tarihi; FEFO çıkışın ve kalite blokajının temeli.

- `lot_id` SERIAL PK
- `varyant_id` INT FK→Urun_Varyantlari NOT NULL
- `tedarikci_isletme_id` INT FK→Isletmeler
- `lot_no` VARCHAR(50) NOT NULL
- `uretim_tarihi` DATE
- `son_kullanma_tarihi` DATE
- `kalite_durumu` VARCHAR(10) NOT NULL DEFAULT 'KARANTINA' CHECK IN('KARANTINA','ONAYLI','RED')
- *Tablo kısıtı:* UQ(varyant_id, lot_no)
- *Tablo kısıtı:* UQ(lot_id, varyant_id)  -- bileşik FK hedefi
- *Tablo kısıtı:* CHECK(son_kullanma_tarihi IS NULL OR uretim_tarihi IS NULL OR son_kullanma_tarihi > uretim_tarihi)

## 45 · Seri_Numaralari

*Amaç:* Tekil ürün takibi (IMEI, ÜTS). Lokasyon yalnızca ürün stoktayken doludur; depo, lokasyon üzerinden bulunur.

- `seri_id` SERIAL PK
- `varyant_id` INT FK→Urun_Varyantlari NOT NULL
- `lot_id` INT FK→Parti_Lotlar
- `seri_no` VARCHAR(80) NOT NULL
- `uts_no` VARCHAR(100) UQ
- `mevcut_lokasyon_id` INT FK→Depo_Lokasyonlari
- `durum` VARCHAR(10) NOT NULL CHECK IN('STOKTA','SATILDI','SERVISTE','HURDA')
- `garanti_bitis` DATE
- *Tablo kısıtı:* UQ(varyant_id, seri_no)
- *Tablo kısıtı:* CHECK((durum = 'STOKTA') = (mevcut_lokasyon_id IS NOT NULL))
- *Tablo kısıtı:* FK(lot_id, varyant_id) -> Parti_Lotlar(lot_id, varyant_id)  -- lot doğru ürüne ait

## 46 · Garanti_Servis_Kayitlari

*Amaç:* Seri numaralı ürünlerin arıza ve garanti servis kayıtları.

- `servis_id` SERIAL PK
- `seri_id` INT FK→Seri_Numaralari NOT NULL
- `basvuran_isletme_id` INT FK→Isletmeler NOT NULL
- `kayit_no` VARCHAR(30) NOT NULL UQ
- `bildirim_tarihi` TIMESTAMPTZ NOT NULL DEFAULT now()
- `ariza_tanimi` TEXT NOT NULL
- `garanti_kapsaminda_mi` BOOLEAN NOT NULL
- `servis_ucreti` NUMERIC(12,2) NOT NULL DEFAULT 0 CHECK(>=0)
- `durum` VARCHAR(10) NOT NULL CHECK IN('ACIK','ONARIMDA','TAMAMLANDI','RED')

## 47 · Stok_Bakiyeleri

*Amaç:* Anlık stok önbelleği (bilinçli istisna). Yalnızca tetikleyiciler yazar; rezerve miktar fiziksel miktarı aşamaz.

- `stok_id` BIGSERIAL PK
- `varyant_id` INT FK→Urun_Varyantlari NOT NULL
- `lokasyon_id` INT FK→Depo_Lokasyonlari NOT NULL
- `lot_id` INT FK→Parti_Lotlar
- `fiziksel_miktar` NUMERIC(14,3) NOT NULL DEFAULT 0 CHECK(>=0)
- `rezerve_miktar` NUMERIC(14,3) NOT NULL DEFAULT 0 CHECK(>=0)
- `kullanilabilir_miktar` NUMERIC(14,3) GENERATED (fiziksel_miktar - rezerve_miktar) STORED
- *Tablo kısıtı:* UNIQUE NULLS NOT DISTINCT (varyant_id, lokasyon_id, lot_id)
- *Tablo kısıtı:* CHECK(rezerve_miktar <= fiziksel_miktar)
- *Tablo kısıtı:* FK(lot_id, varyant_id) -> Parti_Lotlar(lot_id, varyant_id)  -- lot doğru ürüne ait
