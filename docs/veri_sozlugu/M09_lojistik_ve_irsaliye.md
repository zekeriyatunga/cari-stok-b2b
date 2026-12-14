# M9 Lojistik ve irsaliye  (M09)

**Sahibi:** Yoldas · **Tablo numaraları:** 61–68 · **Adet:** 8

Sütun satırı okuma: `PK` birincil anahtar, `FK→Tablo` yabancı anahtar, `UQ` benzersiz, `NOT NULL` boş olamaz, `CHECK(...)` koşul, `DEFAULT` varsayılan değer. İtalik satırlar tablo düzeyi kısıtlardır (ör. `UQ(a, b)`, bileşik FK, kısmi unique index).

## 61 · Araclar

*Amaç:* Taşıyıcı veya özmal araçlar (e-irsaliye için plaka zorunlu).

- `arac_id` SERIAL PK
- `sahip_isletme_id` INT FK→Isletmeler NOT NULL
- `plaka` VARCHAR(12) NOT NULL UQ
- `dorse_plaka` VARCHAR(12)
- `arac_tipi` VARCHAR(10) NOT NULL CHECK IN('PANELVAN','KAMYON','TIR','FRIGO')

## 62 · Soforler

*Amaç:* Şoförler araçtan ayrı tutulur (bir şoför farklı araçları kullanabilir). TCKN sütununa sütun düzeyi yetkiyle yalnızca lojistik rolü erişir.

- `sofor_id` SERIAL PK
- `isletme_id` INT FK→Isletmeler NOT NULL
- `ad` VARCHAR(60) NOT NULL
- `soyad` VARCHAR(60) NOT NULL
- `tckn` CHAR(11) NOT NULL UQ CHECK(~ '^[0-9]{11}$')
- `telefon` VARCHAR(20)

## 63 · Sevkiyatlar

*Amaç:* Bir araç seferi; birden çok irsaliyeyi taşıyabilir. Teslim kanıtı (POD) burada tutulur.

- `sevkiyat_id` SERIAL PK
- `tasiyici_isletme_id` INT FK→Isletmeler NOT NULL
- `arac_id` INT FK→Araclar
- `sofor_id` INT FK→Soforler
- `takip_no` VARCHAR(50)
- `cikis_tarihi` TIMESTAMPTZ
- `teslim_tarihi` TIMESTAMPTZ
- `teslim_alan` VARCHAR(100)
- `navlun_tutari` NUMERIC(12,2) NOT NULL DEFAULT 0 CHECK(>=0)
- `durum` VARCHAR(10) NOT NULL CHECK IN('PLANLANDI','YOLDA','TESLIM','IPTAL')
- *Tablo kısıtı:* CHECK(teslim_tarihi IS NULL OR teslim_tarihi >= cikis_tarihi)

## 64 · Irsaliyeler

*Amaç:* Malın fiziksel sevk belgesi (e-irsaliye). Satış sevki ve iade aynı yapıyla, tip alanıyla ayrılır.

- `irsaliye_id` SERIAL PK
- `irsaliye_no` VARCHAR(30) NOT NULL UQ
- `ettn` UUID UQ
- `irsaliye_tipi` VARCHAR(5) NOT NULL CHECK IN('SEVK','IADE')
- `gonderen_isletme_id` INT FK→Isletmeler NOT NULL
- `alici_isletme_id` INT FK→Isletmeler NOT NULL
- `teslimat_adres_id` INT NOT NULL
- `sevkiyat_id` INT FK→Sevkiyatlar
- `sevk_tarihi` TIMESTAMPTZ NOT NULL
- `durum` VARCHAR(10) NOT NULL CHECK IN('TASLAK','ONAYLANDI','IPTAL')
- *Tablo kısıtı:* CHECK(gonderen_isletme_id <> alici_isletme_id)
- *Tablo kısıtı:* FK(teslimat_adres_id, alici_isletme_id) -> Adresler(adres_id, isletme_id)

## 65 · Irsaliye_Detaylari

*Amaç:* Sevk edilen kalem. Kaynak lokasyon gönderenin rafı (stok düşer), hedef lokasyon mal kabulde alıcının rafı (stok artar). Platform dışı taraf için ilgili lokasyon boş kalır.

- `irsaliye_detay_id` SERIAL PK
- `irsaliye_id` INT FK→Irsaliyeler NOT NULL
- `siparis_detay_id` INT
- `varyant_id` INT FK→Urun_Varyantlari NOT NULL
- `lot_id` INT FK→Parti_Lotlar
- `birim_id` SMALLINT FK→Birimler NOT NULL
- `miktar` NUMERIC(14,3) NOT NULL CHECK(>0)
- `kaynak_lokasyon_id` INT FK→Depo_Lokasyonlari
- `hedef_lokasyon_id` INT FK→Depo_Lokasyonlari
- `teslim_alinan_miktar` NUMERIC(14,3) CHECK(>=0 AND <= miktar)
- *Tablo kısıtı:* CHECK(num_nonnulls(kaynak_lokasyon_id, hedef_lokasyon_id) >= 1)
- *Tablo kısıtı:* FK(siparis_detay_id, varyant_id) -> Siparis_Detaylari(siparis_detay_id, varyant_id)
- *Tablo kısıtı:* FK(lot_id, varyant_id) -> Parti_Lotlar(lot_id, varyant_id)  -- lot doğru ürüne ait

## 66 · Irsaliye_Seri_Numaralari

*Amaç:* Hangi seri numaralı ürünün hangi irsaliye satırıyla çıktığı (N:M ara tablo).

- `irsaliye_detay_id` INT PK FK→Irsaliye_Detaylari
- `seri_id` INT PK FK→Seri_Numaralari

## 67 · Sevkiyat_Paketleri

*Amaç:* SSCC barkodlu koli/palet; alıcı tek barkodla tüm paleti teslim alır.

- `paket_id` SERIAL PK
- `sevkiyat_id` INT FK→Sevkiyatlar NOT NULL
- `sscc` CHAR(18) NOT NULL UQ CHECK(~ '^[0-9]{18}$')
- `kap_tipi` VARCHAR(10) NOT NULL CHECK IN('KOLI','PALET','KONTEYNER')
- `brut_agirlik_kg` NUMERIC(10,2) CHECK(>0)

## 68 · Paket_Icerikleri

*Amaç:* Karışık paletler için paket içeriği (N:M ara tablo).

- `paket_id` INT PK FK→Sevkiyat_Paketleri
- `irsaliye_detay_id` INT PK FK→Irsaliye_Detaylari
- `miktar` NUMERIC(14,3) NOT NULL CHECK(>0)
