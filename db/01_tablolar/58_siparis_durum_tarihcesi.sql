-- Tablo 58: Siparis_Durum_Tarihcesi
-- Modül: M8 Sipariş ve rezervasyon | Sahibi: Zekeriya
-- Tanım: docs/veri_sozlugu/M08_*.md dosyasında "58 · Siparis_Durum_Tarihcesi" başlığı
-- Not: Sadece CREATE TABLE ve kısıtları yaz. Örnek veri db/02_ornek_veri/, denemeler db/testler/ altına gider.

CREATE TABLE Siparis_Durum_Tarihcesi (
    tarihce_id BIGSERIAL PRIMARY KEY,
    siparis_id INT NOT NULL REFERENCES Siparisler(siparis_id),
    eski_durum_id SMALLINT REFERENCES Siparis_Durumlari(durum_id),
    yeni_durum_id SMALLINT NOT NULL REFERENCES Siparis_Durumlari(durum_id),
    kullanici_id INT NOT NULL REFERENCES Kullanicilar(kullanici_id),
    degisim_tarihi TIMESTAMPTZ NOT NULL DEFAULT now()
);
