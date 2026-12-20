# YagizGulsen Portfolyo Sitesi

Nesne Tabanlı Programlama dersi dönem sonu projesi. MSSQL veritabanlı, yönetim panelli, katmanlı mimariyle yazılmış ASP.NET Web Forms sitesi.

**Kullanılanlar:** C#, .NET Framework 4.8, Entity Framework 6, FluentValidation, Repository deseni
**Katmanlar:** Core, Entity, DTO, DataProvider, Business, UI

## Kurulum

### 1. Gerekli programlar (bir kez)

[Visual Studio Community](https://visualstudio.microsoft.com/tr/downloads/) (2022 veya daha yenisi). Installer'da şunlar işaretli olmalı:

- **İş yükleri:** ASP.NET ve web geliştirme
- **Tek tek bileşenler:** .NET Framework 4.8 hedefleme paketi ve SQL Server Express LocalDB

### 2. Projeyi indir

Bu sayfada yeşil **Code** düğmesi > **Download ZIP**. İnen ZIP'e sağ tıkla > **Tümünü ayıkla** ve masaüstüne çıkar.

Git kullanıyorsan: `git clone https://github.com/Prettyinmylife/NTP.git`

### 3. Veritabanını kur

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
