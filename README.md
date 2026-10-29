# Cari-Stok B2B Projesi

## 1. Geliştirme Ortamı Kurulumu (K-00)

### 1.1. Sanal Ortam (Virtual Environment)
```bash
python -m venv venv
# Windows PowerShell için:
.\venv\Scripts\Activate.ps1
# Git Bash için:
source venv/Scripts/activate

pip install -r requirements.txt
```

### 1.2. Çevre Değişkenleri (.env)
Kök dizindeki `.env.example` dosyasını kopyalayıp `.env` adında yeni bir dosya oluşturun ve yerel PostgreSQL şifrenizi girin:
```env
DB_HOST=localhost
DB_PORT=5432
DB_NAME=cari_stok
DB_USER=postgres
DB_PASSWORD=kendi_yerel_sifreniz
```

### 1.3. Veritabanının Hazırlanması
1. pgAdmin veya psql ile yerel makinenizde `cari_stok` adında boş bir veritabanı açın:
   ```sql
   CREATE DATABASE cari_stok;
   ```
2. Bağlantıyı doğrulamak için proje kök dizininde şu komutu çalıştırın:
   ```bash
   python -m app.db_test
   ```
   Ekranda `[BAŞARILI]` çıktısını görmelisiniz.

---

## 2. Git Kuralları ve İş Akışı

Kesin Kural: `main` dalına doğrudan kod/dosya push edilmez! Her geliştirme Pull Request (PR) üzerinden gelir.

### 2.1. Standart Geliştirme Döngüsü
1. Her çalışmaya başlamadan önce ana daldaki güncellemeleri çekin:
   ```bash
   git checkout main
   git pull origin main
   ```
2. Size atanan görev için yeni bir dal açın ve o dala geçin:
   ```bash
   git checkout -b kisi/gorev-id-aciklama
   ```
3. İlgili dosyaları düzenleyin, test edin ve sahneye alın:
   ```bash
   git add .
   ```
4. Görev kodunu belirten net bir commit mesajı yazın:
   ```bash
   git commit -m "GÖREV-ID: Yapılan işin kısa özeti"
   ```
5. Dalınızı GitHub'a gönderin:
   ```bash
   git push -u origin kisi/gorev-id-aciklama
   ```
6. GitHub arayüzüne girerek açılan bildirimden `main` dalına doğru bir **Pull Request (PR)** oluşturun ve inceleme için yöneticiyi (Zekeriya) atayın.

---

### 2.2. Ekip Üyeleri İçin Örnek Komut Akışları

#### 1. Buğra (İlk Görev: B-01 Depolar Tablosu)
```bash
# 1. Dalı aç ve geçiş yap
git checkout -b bugra/B-01-depolar

# ... db/01_tablolar/05_depolar.sql dosyasını yaz ve test et ...

# 2. Değişiklikleri kaydet
git add .
git commit -m "B-01: Depolar tablosu ve kısıtları tanımlandı"

# 3. Dalı uzak depoya gönder
git push -u origin bugra/B-01-depolar
```

#### 2. Yoldaş (İlk Görev: Yo-01 Kategoriler Tablosu)
```bash
# 1. Dalı aç ve geçiş yap
git checkout -b yoldas/Yo-01-kategoriler

# ... db/01_tablolar/06_kategoriler.sql dosyasını yaz ve test et ...

# 2. Değişiklikleri kaydet
git add .
git commit -m "Yo-01: Kategoriler tablosu ve self-ref ilişkisi tamamlandı"

# 3. Dalı uzak depoya gönder
git push -u origin yoldas/Yo-01-kategoriler
```

#### 3. Emin (İlk Görev: E-01 İşletme Verileri ve Kısıt Testleri)
```bash
# 1. Dalı aç ve geçiş yap
git checkout -b emin/E-01-isletmeler-test

# ... db/02_ornek_veri/ ve db/testler/ dosyalarını hazırla ...

# 2. Değişiklikleri kaydet
git add .
git commit -m "E-01: İşletmeler örnek verileri ve kısıt doğrulama testleri eklendi"

# 3. Dalı uzak depoya gönder
git push -u origin emin/E-01-isletmeler-test
```

#### 4. Zekeriya (İlk Görev: Z-02 Roller ve İşletmeler Referans Tabloları)
```bash
# 1. Dalı aç ve geçiş yap
git checkout -b zekeriya/Z-02-roller-isletmeler

# ... db/01_tablolar/01_roller.sql ve 02_isletmeler.sql dosyalarını yaz ...

# 2. Değişiklikleri kaydet
git add .
git commit -m "Z-02: Referans tablolar (Roller ve Isletmeler) kısıtlarıyla tamamlandı"

# 3. Dalı uzak depoya gönder
git push -u origin zekeriya/Z-02-roller-isletmeler
```

```
