# Tetikleyiciler, fonksiyonlar, prosedürler ve görünümler

Bu dosya veri sözlüğünün 4. ve 5. bölümlerinin kopyasıdır. Her nesnenin sahibi sütunda yazılıdır.

## Tetikleyiciler (26)

- **trg_kategori_dongu_engel** — Kategoriler BEFORE INSERT/UPDATE. Üst kategori zincirinde kaydın kendisi varsa (özyinelemeli sorgu) işlemi reddeder. *(Sahibi: Yoldas)*
- **trg_ozellik_deger_tip_kontrol** — Varyant_Ozellik_Degerleri BEFORE INSERT/UPDATE. Dolu değer sütunu, özelliğin veri_tipi ile uyuşmalı; zorunlu özellikler eksik bırakılamaz. *(Sahibi: Yoldas)*
- **trg_fiyat_gecmisi** — Urun_Varyantlari AFTER UPDATE OF liste_fiyati. Eski ve yeni fiyatı Urun_Fiyat_Gecmisi'ne yazar. *(Sahibi: Yoldas)*
- **trg_recete_bilesen_kontrol** — Recete_Bilesenleri BEFORE INSERT/UPDATE. Bileşen, reçetenin mamulü olamaz. *(Sahibi: Yoldas)*
- **trg_kalite_sonuc_lot** — Kalite_Kontrol_Kayitlari AFTER INSERT / AFTER UPDATE OF uygun_mu. Kritik kriterde uygun_mu = FALSE ise lot RED; tüm kritik kriterler uygunsa ONAYLI olur. *(Sahibi: Yoldas)*
- **trg_stok_hareket_bakiye** — Stok_Hareketleri AFTER INSERT. Hareket tipinin yönüne göre Stok_Bakiyeleri satırını ekler/günceller (tek fiziksel değişim noktası). Fiziksel miktar eksiye düşerse CHECK hatası işlemi geri alır. *(Sahibi: Bugra)*
- **trg_defter_degistirilemez** — Stok_Hareketleri ve Cari_Hareketler BEFORE UPDATE/DELETE. Değişikliği reddeder; düzeltme ters kayıtla yapılır. *(Sahibi: Bugra)*
- **trg_sevk_uygunluk** — Irsaliye_Detaylari BEFORE INSERT. Kategori lot/seri/SKT zorunluluğu, lot RED veya KARANTINA, SKT geçmiş, zorunlu ürün belgesi geçersiz ve sevk toplamının sipariş miktarını aşması durumlarında reddeder. *(Sahibi: Bugra)*
- **trg_irsaliye_stok** — Irsaliye_Detaylari AFTER INSERT / AFTER UPDATE OF teslim_alinan_miktar. Kaynak lokasyondan SATIS_CIKIS/IADE_CIKIS, mal kabulde hedef lokasyona ALIS_GIRIS/IADE_GIRIS hareketi yazar; ilgili rezervasyonu SEVK yapar. *(Sahibi: Bugra)*
- **trg_irsaliye_seri** — Irsaliye_Seri_Numaralari AFTER INSERT. Seri numarasının durumunu ve mevcut lokasyonunu günceller. *(Sahibi: Bugra)*
- **trg_transfer_kontrol** — Transfer_Detaylari BEFORE INSERT/UPDATE. Lokasyonlar transferin kaynak/hedef deposuna ait olmalı, iki depo aynı işletmede olmalı. *(Sahibi: Bugra)*
- **trg_transfer_hareket** — Depo_Transferleri AFTER UPDATE OF durum. YOLDA: gönderilen miktar kadar TRANSFER_CIKIS; TAMAM: teslim alınan kadar TRANSFER_GIRIS. *(Sahibi: Bugra)*
- **trg_sayim_onay** — Stok_Sayimlari AFTER UPDATE OF durum. ONAYLANDI olduğunda fark kadar SAYIM_FAZLA veya SAYIM_EKSIK hareketi üretir. *(Sahibi: Bugra)*
- **trg_kritik_stok_bildirim** — Stok_Bakiyeleri AFTER UPDATE. Depo toplamı Depo_Urun_Parametreleri.min_stok altına düşerse Bildirimler kaydı açar. *(Sahibi: Bugra)*
- **trg_audit_log** — Siparisler, Faturalar, Urun_Varyantlari, Musteri_Ozel_Fiyatlar, Cari_Risk_Limitleri AFTER UPDATE/DELETE. Eski ve yeni satırı JSONB olarak Sistem_Loglari'na yazar. *(Sahibi: Bugra)*
- **trg_siparis_onay** — Siparisler AFTER UPDATE OF durum_id. Rezerve eden duruma geçişte kalemleri FEFO sırasıyla SELECT … FOR UPDATE ile rezerve eder, yetersizlikte işlemi geri alır; iptalde rezervasyonları IPTAL yapar. *(Sahibi: Zekeriya)*
- **trg_siparis_durum_tarihce** — Siparisler AFTER UPDATE OF durum_id. Geçişi Siparis_Durum_Tarihcesi'ne yazar. Kullanıcıyı `app.kullanici_id` oturum değişkeninden okur, boşsa işlemi reddeder. *(Sahibi: Zekeriya)*
- **trg_rezervasyon_bakiye** — Stok_Rezervasyonlari AFTER INSERT/UPDATE. AKTIF rezervasyon toplamını Stok_Bakiyeleri.rezerve_miktar'a yansıtır. *(Sahibi: Zekeriya)*
- **trg_belge_toplam** — Teklif_Detaylari, Siparis_Detaylari, Fatura_Detaylari AFTER INSERT/UPDATE/DELETE. Başlıktaki genel_toplam'ı kalemlerden yeniden hesaplar (istisna a); iskonto düşülmüş, KDV dahil tutardır. *(Sahibi: Zekeriya)*
- **trg_cari_risk_kontrol** — Siparisler BEFORE UPDATE OF durum_id. Onaya geçişte vw_cari_risk_durumu ile limiti kontrol eder; siparis_engelle_mi ise reddeder, değilse bildirim üretir. *(Sahibi: Emin)*
- **trg_fatura_onay_cari** — Faturalar AFTER UPDATE OF durum. ONAYLANDI: tek cari kayıt (SATIS/FARK borç, IADE alacak). IPTAL: tek ters kayıt. *(Sahibi: Emin)*
- **trg_odeme_cari** — Odemeler AFTER INSERT / UPDATE OF durum. Alacak kaydı açar; iptalde ters kayıt yazar. *(Sahibi: Emin)*
- **trg_hesap_hareket_kontrol** — Hesap_Hareketleri BEFORE INSERT. Hesabın sahibi ödemenin ilgili tarafı olmalı (CIKIS: ödeyen, GIRIS: alan); kasa bakiyesi eksiye düşemez. *(Sahibi: Emin)*
- **trg_odeme_kapatma_kontrol** — Odeme_Kapatmalari BEFORE INSERT/UPDATE. Kapatma toplamı ödeme tutarını, fatura için kapatılan toplam fatura tutarını aşamaz; taraflar aynı olmalı. *(Sahibi: Emin)*
- **trg_cek_odeme_kontrol** — Odemeler (CONSTRAINT TRIGGER, DEFERRABLE). Çek/senet gerektiren yöntemde işlem sonunda bağlı bir ALINDI/CIRO hareketi olmalı. *(Sahibi: Emin)*
- **trg_iade_miktar_kontrol** — Iade_Detaylari BEFORE INSERT/UPDATE. Bir fatura kalemi için iade toplamı faturalanan miktarı aşamaz. *(Sahibi: Emin)*

## Fonksiyonlar, prosedürler, görünümler

- **fn_kimlik_dogrula(kullanici_adi, sifre)** (Fonksiyon) — `SECURITY DEFINER` ile `Kullanicilar.sifre_hash` üzerinden giriş doğrulaması yapar; aktif kullanıcının kimlik, işletme (`app.isletme_id`) ve rol bilgilerini döndürür, `son_giris` alanını günceller. *(Sahibi: Zekeriya)*
- **fn_birim_cevir(urun, birim, miktar)** (Fonksiyon) — Miktarı ürünün temel birimine çevirir. *(Sahibi: Yoldas)*
- **fn_gecerli_vergi_orani(vergi, tarih)** (Fonksiyon) — Tarihte yürürlükteki oranı döndürür. *(Sahibi: Yoldas)*
- **fn_efektif_birim_fiyat(satici, alici, varyant, birim, miktar, tarih)** (Fonksiyon) — Öncelik: 1) aktif çerçeve sözleşme fiyatı, 2) müşteri özel fiyatı, 3) alıcıya atanmış fiyat listesinin miktar kademesi (öncelik sırasıyla), 4) liste fiyatı. *(Sahibi: Yoldas)*
- **sp_stok_hareketi_yaz(...)** (Prosedür) — Stok giriş/çıkış ekranı için `SECURITY DEFINER` yetkisiyle ilgili kaynak belge satırını (sayım/irsaliye) ve `Stok_Hareketleri` kaydını tek transaction'da yazar; doğrudan tablo yazma yetkisi olmadan stok defterini günceller. *(Sahibi: Zekeriya)*
- **sp_uretim_emri_tamamla(emir, miktar, lot_no)** (Prosedür) — Bileşenleri fire oranıyla URETIM_SARF, mamulü yeni lotla URETIM_GIRIS olarak tek transaction'da yazar. *(Sahibi: Yoldas)*
- **sp_tekliften_siparis_olustur(teklif)** (Prosedür) — KABUL edilen teklifi sipariş ve kalemlerine çevirir, teklifi SIPARIS yapar. Siparişi oluşturan kişi `app.kullanici_id` değişkeninden okunur. *(Sahibi: Zekeriya)*
- **sp_irsaliyelerden_fatura_kes(irsaliye[])** (Prosedür) — Aynı taraflara ait irsaliyelerin faturalanmamış kalemlerinden TASLAK fatura üretir; cariye yazmaz. *(Sahibi: Emin)*
- **sp_odeme_kaydet(...)** (Prosedür) — Ödeme, hesap hareketleri ve fatura kapatmalarını tek transaction'da yazar. *(Sahibi: Emin)*
- **fn_skt_bildirim_uret()** (Zamanlanmış fonksiyon) — Günlük çalışır (pg_cron veya uygulama zamanlayıcısı); SKT'si 30 gün içinde olan lotlar için bildirim üretir. *(Sahibi: Bugra)*
- **vw_depo_stok** (Görünüm) — Depo ve varyant bazında fiziksel, rezerve ve kullanılabilir miktar. *(Sahibi: Bugra)*
- **vw_fefo_envanter** (Görünüm) — Kullanılabilir stok, SKT'ye göre sıralı (rezervasyon kaynağı). *(Sahibi: Bugra)*
- **vw_transfer_fire** (Görünüm) — Transfer kalemi bazında gönderilen – teslim alınan farkı. *(Sahibi: Bugra)*
- **vw_siparis_sevk_durumu** (Görünüm) — Sipariş kalemi bazında sipariş, sevk edilen ve kalan miktar. *(Sahibi: Zekeriya)*
- **vw_sozlesme_gerceklesme** (Görünüm) — Sözleşme kalemi bazında taahhüt ve gerçekleşen miktar. *(Sahibi: Zekeriya)*
- **vw_fatura_odeme_durumu** (Görünüm) — Fatura bazında kapatılan ve kalan tutar, vade durumu. *(Sahibi: Emin)*
- **vw_cari_bakiye / vw_cari_risk_durumu** (Görünüm) — Firma çifti bazında bakiye; limit, açık risk ve kalan limit. *(Sahibi: Emin)*
- **vw_cari_yaslandirma** (Görünüm) — Açık alacakların 0–30, 31–60, 61–90, 90+ gün dağılımı. *(Sahibi: Emin)*
- **vw_kasa_banka_bakiye / vw_cek_senet_portfoy** (Görünüm) — Hesap bakiyeleri; çekin son hareketine göre durumu ve elinde bulunduran firma. *(Sahibi: Emin)*
- **vw_ortalama_maliyet / mv_satis_karlilik** (Görünüm / materialized) — Ağırlıklı ortalama maliyet; kategori, marka, sektör ve ay bazında satış ve brüt kâr. *(Sahibi: Yoldas)*
