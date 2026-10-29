# cari-stok-b2b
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

1. Güncel kodu çekin:
   ```bash
   git pull origin main
   ```
2. Size atanan dalı açın (Format: `adiniz/gorev-id`):
   ```bash
   git checkout -b bugra/B-01-depolar
   ```
3. Dosyanızı düzenleyin ve commit atın:
   ```bash
   git add .
   git commit -m "B-01: Depolar tablosu kısıtları tanımlandı"
   ```
4. Dalınızı uzak depoya gönderin:
   ```bash
   git push -u origin bugra/B-01-depolar
   ```
5. GitHub arayüzüne girerek `main` dalına doğru bir **Pull Request (PR)** açın ve inceleme için yöneticiyi (Zekeriya) etiketleyin.