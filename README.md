# YagizGulsen Portfolyo Sitesi

Nesne Tabanlı Programlama dersi dönem sonu projesi. MSSQL veritabanlı, yönetim panelli, katmanlı mimariyle yazılmış ASP.NET Web Forms sitesi.

**Kullanılanlar:** C#, .NET Framework 4.8, Entity Framework 6, FluentValidation, Repository deseni
**Katmanlar:** Core, Entity, DTO, DataProvider, Business, UI

## Kurulum

### 1. Visual Studio (bir kez)

[Visual Studio Community](https://visualstudio.microsoft.com/tr/downloads/) (2022 veya daha yenisi). Installer'da şunlar işaretli olmalı:

- **İş yükleri:** ASP.NET ve web geliştirme
- **Tek tek bileşenler:** .NET Framework 4.8 hedefleme paketi ve SQL Server Express LocalDB

Son ikisi eksikse Visual Studio proje açılınca Çözüm Gezgini'nde haber verir, oradan **Yükle** denebilir.

### 2. Projeyi indir

Bu sayfada yeşil **Code** düğmesi > **Download ZIP**. İnen ZIP'e sağ tıkla > **Tümünü ayıkla** ve masaüstüne çıkar.

Git kullanıyorsan: `git clone https://github.com/Prettyinmylife/NTP.git`

### 3. Aç ve çalıştır

`YagizGulsen/YagizGulsen.sln` dosyasını Visual Studio ile aç, **F5**'e bas. İlk çalıştırmada veritabanı kendiliğinden kurulur, site tarayıcıda açılır.

- "Yalnızca güvenilir kaynaklardan gelen projeleri açın" uyarısı çıkarsa **Tamam** de.
- Veritabanı zaten varsa dokunulmaz, eklediğin kayıtlar kalır.

### 4. Yönetim paneli

Sayfanın en altındaki **Yönetim girişi** bağlantısı. Kullanıcı adı `admin`, şifre `123456`.

### Visual Studio'yu açmadan

Aynı programlar kuruluyken önce `1_VERITABANINI_KUR.bat`, sonra `2_SITEYI_AC.bat` dosyasına çift tıkla. "Windows bilgisayarınızı korudu" uyarısı çıkarsa **Ek bilgi > Yine de çalıştır**. Kapatmak için siyah pencereyi kapat.

Sorun çıkarsa çözümler [0_ONCE_BENI_OKU.txt](0_ONCE_BENI_OKU.txt) dosyasında.

## Klasörler

| Yol | İçerik |
|---|---|
| `YagizGulsen/` | Projenin tamamı (6 katman, paketler, SQL scripti) |
| `YagizGulsen/PROJE_ANLATIMI.md` | Projenin anlatımı, hocanın soruları ve cevapları |
| `Belgeler/` | Çalışma soruları (PDF) ve sergi posteri |
| `araclar/` | `2_SITEYI_AC.bat` dosyasının kullandığı komutlar |
