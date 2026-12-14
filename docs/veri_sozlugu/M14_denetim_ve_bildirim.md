# M14 Denetim ve bildirim  (M14)

**Sahibi:** Bugra · **Tablo numaraları:** 95–96 · **Adet:** 2

Sütun satırı okuma: `PK` birincil anahtar, `FK→Tablo` yabancı anahtar, `UQ` benzersiz, `NOT NULL` boş olamaz, `CHECK(...)` koşul, `DEFAULT` varsayılan değer. İtalik satırlar tablo düzeyi kısıtlardır (ör. `UQ(a, b)`, bileşik FK, kısmi unique index).

## 95 · Sistem_Loglari

*Amaç:* Kritik tablolardaki değişikliklerin önceki/sonraki hali (JSONB, polimorfik referans – bilinçli istisna).

- `log_id` BIGSERIAL PK
- `kullanici_id` INT FK→Kullanicilar
- `tablo_adi` VARCHAR(60) NOT NULL
- `kayit_id` BIGINT NOT NULL
- `islem` VARCHAR(6) NOT NULL CHECK IN('INSERT','UPDATE','DELETE')
- `eski_veri` JSONB
- `yeni_veri` JSONB
- `islem_tarihi` TIMESTAMPTZ NOT NULL DEFAULT now()

## 96 · Bildirimler

*Amaç:* Kritik stok, yaklaşan SKT, risk limiti ve vade uyarıları.

- `bildirim_id` BIGSERIAL PK
- `hedef_isletme_id` INT FK→Isletmeler NOT NULL
- `hedef_kullanici_id` INT FK→Kullanicilar
- `tip` VARCHAR(15) NOT NULL CHECK IN('KRITIK_STOK','SKT','RISK_LIMIT','VADE','ONAY_BEKLIYOR')
- `oncelik` VARCHAR(6) NOT NULL DEFAULT 'NORMAL' CHECK IN('DUSUK','NORMAL','YUKSEK')
- `mesaj` VARCHAR(500) NOT NULL
- `kaynak_tablo` VARCHAR(60)
- `kaynak_kayit_id` BIGINT
- `okundu_mu` BOOLEAN NOT NULL DEFAULT FALSE
- `olusturma_tarihi` TIMESTAMPTZ NOT NULL DEFAULT now()
