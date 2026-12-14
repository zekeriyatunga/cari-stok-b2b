# M4 Ürün kataloğu  (M04)

**Sahibi:** Yoldas · **Tablo numaraları:** 20–32 · **Adet:** 13

Sütun satırı okuma: `PK` birincil anahtar, `FK→Tablo` yabancı anahtar, `UQ` benzersiz, `NOT NULL` boş olamaz, `CHECK(...)` koşul, `DEFAULT` varsayılan değer. İtalik satırlar tablo düzeyi kısıtlardır (ör. `UQ(a, b)`, bileşik FK, kısmi unique index).

## 20 · Kategoriler

*Amaç:* Sınırsız derinlikte kategori ağacı (öz-referans). Lot, seri no ve SKT zorunluluğu kategori bazında tanımlanır; döngü tetikleyiciyle engellenir.

- `kategori_id` SERIAL PK
- `ust_kategori_id` INT FK→Kategoriler
- `sektor_id` SMALLINT FK→Sektorler
- `kod` VARCHAR(20) NOT NULL UQ
- `ad` VARCHAR(100) NOT NULL
- `lot_zorunlu_mu` BOOLEAN NOT NULL DEFAULT FALSE
- `seri_zorunlu_mu` BOOLEAN NOT NULL DEFAULT FALSE
- `skt_zorunlu_mu` BOOLEAN NOT NULL DEFAULT FALSE
- *Tablo kısıtı:* CHECK(ust_kategori_id <> kategori_id)

## 21 · Markalar

*Amaç:* Üretici marka tanımları.

- `marka_id` SERIAL PK
- `kod` VARCHAR(30) NOT NULL UQ
- `ad` VARCHAR(100) NOT NULL
- `mensei_ulke_id` SMALLINT FK→Ulkeler

## 22 · Birimler

*Amaç:* Adet, koli, palet, kg, litre, metre gibi ölçü birimleri (e-belgedeki UN/ECE kodu ile).

- `birim_id` SMALLSERIAL PK
- `kod` VARCHAR(10) NOT NULL UQ
- `ad` VARCHAR(40) NOT NULL
- `unece_kodu` VARCHAR(5)
- `kesirli_mi` BOOLEAN NOT NULL DEFAULT FALSE

## 23 · Vergi_Tanimlari

*Amaç:* KDV ve tevkifat türleri. Oranın kendisi tarihçeli olarak ayrı tabloda tutulur.

- `vergi_id` SMALLSERIAL PK
- `vergi_tipi` VARCHAR(10) NOT NULL CHECK IN('KDV','TEVKIFAT')
- `kod` VARCHAR(20) NOT NULL UQ
- `ad` VARCHAR(80) NOT NULL

## 24 · Vergi_Oran_Donemleri

*Amaç:* Vergi oranlarının yürürlük dönemleri; aynı vergi için çakışan dönem EXCLUDE kısıtıyla engellenir.

- `donem_id` SERIAL PK
- `vergi_id` SMALLINT FK→Vergi_Tanimlari NOT NULL
- `oran_yuzde` NUMERIC(5,2) NOT NULL CHECK(0..100)
- `baslangic` DATE NOT NULL
- `bitis` DATE
- *Tablo kısıtı:* CHECK(bitis IS NULL OR bitis >= baslangic)
- *Tablo kısıtı:* EXCLUDE USING gist (vergi_id WITH =, daterange(baslangic, bitis, '[]') WITH &&)

## 25 · Urunler

*Amaç:* Ürün kartı. Stok miktarları her zaman temel birimde tutulur.

- `urun_id` SERIAL PK
- `tanimlayan_isletme_id` INT FK→Isletmeler NOT NULL
- `kategori_id` INT FK→Kategoriler NOT NULL
- `marka_id` INT FK→Markalar
- `temel_birim_id` SMALLINT FK→Birimler NOT NULL
- `kdv_vergi_id` SMALLINT FK→Vergi_Tanimlari NOT NULL
- `urun_kodu` VARCHAR(40) NOT NULL
- `ad` VARCHAR(200) NOT NULL
- `gtip_kodu` VARCHAR(12)
- `urun_tipi` VARCHAR(12) NOT NULL CHECK IN('TICARI','HAMMADDE','YARI_MAMUL','MAMUL','SET')
- `aktif_mi` BOOLEAN NOT NULL DEFAULT TRUE
- *Tablo kısıtı:* UQ(tanimlayan_isletme_id, urun_kodu)

## 26 · Urun_Birim_Donusumleri

*Amaç:* 1 koli = 24 adet gibi dönüşümler; çarpan her zaman temel birime göredir, böylece zincirleme dönüşüm olmaz.

- `donusum_id` SERIAL PK
- `urun_id` INT FK→Urunler NOT NULL
- `birim_id` SMALLINT FK→Birimler NOT NULL
- `carpan` NUMERIC(12,4) NOT NULL CHECK(>0)
- `barkod` VARCHAR(20) UQ
- `agirlik_kg` NUMERIC(10,3)
- `hacim_desi` NUMERIC(10,3)
- *Tablo kısıtı:* UQ(urun_id, birim_id)

## 27 · Muadil_Gruplari

*Amaç:* Birbirinin yerine kullanılabilen varyantları gruplar (OEM karşılığı, eşdeğer ilaç vb.).

- `grup_id` SERIAL PK
- `kod` VARCHAR(30) NOT NULL UQ
- `iliski_tipi` VARCHAR(15) NOT NULL CHECK IN('BIREBIR','ETKEN_ESDEGER','OEM')
- `aciklama` VARCHAR(255)

## 28 · Urun_Varyantlari

*Amaç:* Satılabilir/stoklanabilir en küçük birim (SKU). Renk, beden, ebat gibi ayırt edici özellikler EAV tablosunda tutulur.

- `varyant_id` SERIAL PK
- `urun_id` INT FK→Urunler NOT NULL
- `muadil_grup_id` INT FK→Muadil_Gruplari
- `para_birimi_id` SMALLINT FK→Para_Birimleri NOT NULL
- `sku` VARCHAR(50) NOT NULL UQ
- `gtin` VARCHAR(14) UQ
- `varyant_adi` VARCHAR(150) NOT NULL
- `liste_fiyati` NUMERIC(15,2) NOT NULL CHECK(>=0)
- `aktif_mi` BOOLEAN NOT NULL DEFAULT TRUE
- *Tablo kısıtı:* UQ(urun_id, varyant_adi)

## 29 · Ozellik_Tanimlari

*Amaç:* Kategoriye özgü teknik özellik tanımları (renk, beden, sterilizasyon tipi, saklama sıcaklığı).

- `ozellik_id` SERIAL PK
- `kategori_id` INT FK→Kategoriler NOT NULL
- `kod` VARCHAR(40) NOT NULL
- `ad` VARCHAR(100) NOT NULL
- `veri_tipi` VARCHAR(10) NOT NULL CHECK IN('METIN','SAYI','TARIH','MANTIKSAL')
- `birim_etiketi` VARCHAR(20)
- `zorunlu_mu` BOOLEAN NOT NULL DEFAULT FALSE
- *Tablo kısıtı:* UQ(kategori_id, kod)

## 30 · Varyant_Ozellik_Degerleri

*Amaç:* EAV değerleri. Her satırda tek değer sütunu doludur; doğru sütunun dolu olduğu veri tipine göre tetikleyiciyle denetlenir.

- `varyant_id` INT PK FK→Urun_Varyantlari
- `ozellik_id` INT PK FK→Ozellik_Tanimlari
- `deger_metin` VARCHAR(255)
- `deger_sayi` NUMERIC(15,4)
- `deger_tarih` DATE
- `deger_mantiksal` BOOLEAN
- *Tablo kısıtı:* CHECK(num_nonnulls(deger_metin, deger_sayi, deger_tarih, deger_mantiksal) = 1)

## 31 · Urun_Belgeleri

*Amaç:* Ürün sertifikaları. Zorunlu belgesi geçersiz olan ürünün sevki tetikleyiciyle engellenir.

- `belge_id` SERIAL PK
- `urun_id` INT FK→Urunler NOT NULL
- `belge_tipi` VARCHAR(10) NOT NULL CHECK IN('CE','ISO','TSE','MSDS','UTS','HELAL')
- `belge_no` VARCHAR(80) NOT NULL
- `veren_kurum` VARCHAR(120)
- `gecerlilik_baslangic` DATE NOT NULL
- `gecerlilik_bitis` DATE
- `sevk_icin_zorunlu_mu` BOOLEAN NOT NULL DEFAULT TRUE
- *Tablo kısıtı:* UQ(urun_id, belge_tipi, belge_no)
- *Tablo kısıtı:* CHECK(gecerlilik_bitis IS NULL OR gecerlilik_bitis >= gecerlilik_baslangic)

## 32 · Urun_Fiyat_Gecmisi

*Amaç:* Liste fiyatı değişikliklerinin tarihçesi; tetikleyici tarafından yazılır.

- `gecmis_id` BIGSERIAL PK
- `varyant_id` INT FK→Urun_Varyantlari NOT NULL
- `eski_fiyat` NUMERIC(15,2) NOT NULL
- `yeni_fiyat` NUMERIC(15,2) NOT NULL
- `degistiren_id` INT FK→Kullanicilar
- `degisim_tarihi` TIMESTAMPTZ NOT NULL DEFAULT now()
