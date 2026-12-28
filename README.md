# YagizGulsen Portfolyo Sitesi

Nesne Tabanlı Programlama dersi dönem sonu projesi. MSSQL veritabanlı, yönetim panelli, katmanlı mimariyle yazılmış ASP.NET Web Forms sitesi.

**Kullanılanlar:** C#, .NET Framework 4.8, Entity Framework 6, FluentValidation, Repository deseni
**Katmanlar:** Core, Entity, DTO, DataProvider, Business, UI

## Hızlı kurulum (sıfır bilgisayar)

Gereken yalnız 64 bit Windows 10/11 ve internet. Visual Studio gerekmez.

1. Bu sayfada yeşil **Code** düğmesi > **Download ZIP**. İnen ZIP'e sağ tıkla > **Tümünü ayıkla** ve masaüstüne çıkar.
2. `KUR_VE_CALISTIR.bat` dosyasına çift tıkla. "Windows bilgisayarınızı korudu" uyarısı çıkarsa **Ek bilgi > Yine de çalıştır**, yönetici izni isterse **Evet**.
3. Eksik programlar (.NET Framework 4.8, Visual C++ çalışma dosyaları, SQL Server LocalDB, IIS Express) Microsoft'un sitesinden indirilip kurulur, veritabanı hazırlanır, site `http://localhost:51850/` adresinde açılır.

Sonraki açılışlarda `2_SITEYI_AC.bat` yeterli. Yönetim paneli için 5. adıma bak.

## Visual Studio ile kurulum

### 1. Gerekli programlar (bir kez)

[Visual Studio Community](https://visualstudio.microsoft.com/tr/downloads/) (2022 veya daha yenisi). Installer'da şunlar işaretli olmalı:

- **İş yükleri:** ASP.NET ve web geliştirme
- **Tek tek bileşenler:** .NET Framework 4.8 hedefleme paketi ve SQL Server Express LocalDB

### 2. Projeyi indir

Bu sayfada yeşil **Code** düğmesi > **Download ZIP**. İnen ZIP'e sağ tıkla > **Tümünü ayıkla** ve masaüstüne çıkar.

Git kullanıyorsan: `git clone https://github.com/Prettyinmylife/NTP.git`

### 3. Veritabanını kur (hızlı kurulumu yaptıysan atla)

`1_VERITABANINI_KUR.bat` dosyasına çift tıkla. Yeşil "TAMAM. YagizGulsenDb hazır" yazısını bekle.
"Windows bilgisayarınızı korudu" uyarısı çıkarsa: **Ek bilgi > Yine de çalıştır**.

### 4. Siteyi aç

- **Kısa yol:** `2_SITEYI_AC.bat` dosyasına çift tıkla. Kapatmak için siyah pencereyi kapat.
- **Visual Studio ile:** `YagizGulsen/YagizGulsen.sln` dosyasını aç, **YagizGulsen.UI** projesine sağ tıkla > **Başlangıç Projesi Olarak Ayarla**, sonra F5.

### 5. Yönetim paneli

Sayfanın en altındaki **Yönetim girişi** bağlantısı (ya da `http://localhost:51850/Admin/Login.aspx`). Kullanıcı adı `admin`, şifre `123456`.

Sorun çıkarsa çözümler [0_ONCE_BENI_OKU.txt](0_ONCE_BENI_OKU.txt) dosyasında.

## Klasörler

| Yol | İçerik |
|---|---|
| `YagizGulsen/` | Projenin tamamı (6 katman, paketler, SQL scripti) |
| `YagizGulsen/PROJE_ANLATIMI.md` | Projenin anlatımı, hocanın soruları ve cevapları |
| `Belgeler/` | Çalışma soruları (PDF) ve sergi posteri |
| `araclar/` | `.bat` dosyalarının kullandığı komutlar |
