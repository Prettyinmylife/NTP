# YagizGulsen – Portfolyo Sitesi (NTP Dönem Projesi)

MSSQL veritabanlı, yönetim panelli bir portfolyo sitesi. Katmanlı mimari ile yazıldı, arayüz **ASP.NET Web Forms (.aspx)**.

- Veritabanı: MSSQL, 6 tablo (About, Category, Project, Skill, Message, Admin)
- Veri erişimi: Entity Framework 6, **migration yok**. Veritabanı SQL scriptiyle kurulur, EF sadece bağlanır.
- Tasarım desenleri: **Repository** design pattern. Factory projeden çıkarıldı.
- Mimari: hocanın örnek projesindeki yapı (Core, Entity, DataProvider, Business, UI) + DTO
- Doğrulama: **FluentValidation** (try-catch yerine)
- Kaynak yönetimi: **Dispose** (IDisposable + using)

---

## 1. Nasıl çalıştırılır?

1. `YagizGulsen.sln` dosyasını Visual Studio ile aç. **YagizGulsen.UI** başlangıç projesi olmalı (değilse sağ tık → *Set as Startup Project*).
2. **F5** ile çalıştır. Veritabanı yoksa derlemeden önce `Database/YagizGulsenDb.sql` scripti kendiliğinden çalışır ve kurar; varsa dokunulmaz (`YagizGulsen.UI.csproj` içindeki `VeritabaniniHazirla` hedefi, `Database/veritabani_kur.ps1`).
   - Elle kurmak için: *View → SQL Server Object Explorer → (localdb)\MSSQLLocalDB → sağ tık → New Query* → scripti yapıştır → *Execute*.
3. Yönetim paneli: sayfanın en altındaki **Yönetim girişi** → kullanıcı adı **admin**, şifre **123456**.

Başka bir SQL Server kullanılacaksa (örneğin SQLEXPRESS) sadece `YagizGulsen.UI/Web.config` içindeki `Data Source=` kısmı değişir.

---

## 2. Katmanlar (Visual Studio'daki projeler)

```
YagizGulsen (Solution)
├── YagizGulsen.Core          → Ortak altyapı: IEntity, EntityBase, IEntityRepository<T>, EfRepositoryBase
├── YagizGulsen.Entity        → Tablo sınıfları: About, Category, Project, Skill, Message, Admin
├── YagizGulsen.DTO           → UI'a taşınan sade sınıflar: ProjectDto, MessageDto ...
├── YagizGulsen.DataProvider  → Veri erişimi: Abstract (I...DAL), Concrete/Context, Concrete/EntityFramework (Ef...DAL)
├── YagizGulsen.Business      → İş katmanı: Abstract (I...Service), Concrete (...Manager), ValidationRules
└── YagizGulsen.UI            → ASP.NET Web Forms (.aspx): site + Admin paneli
```

**Referans (bağımlılık) yönü:**

| Proje | Kime referans verir? |
|---|---|
| Core | hiçbir projeye (+ EntityFramework paketi) |
| Entity | Core |
| DTO | hiçbir projeye |
| DataProvider | Core, Entity (+ EntityFramework paketi) |
| Business | Core, Entity, DTO, DataProvider (+ FluentValidation paketi) |
| **UI** | **sadece Business ve DTO** |

Bu yapı hocanın `KAtmanlı örnek deneme` projelerindeki mimarinin aynısıdır. Örnekte eksik olan `Core/EntityFramework/Concrete` klasörü eklendi, boş metotlar yazıldı.

**Abstract** klasörlerinde sözleşmeler (interface, yani new'lenemeyenler), **Concrete** klasörlerinde somut sınıflar (new'lenebilenler) durur.

---

## 3. Sırayla ne kodladık? (Sunum sırası)

1. **Veritabanı** (`Database/YagizGulsenDb.sql`): 6 tablo yazıldı. `Project.CategoryId`, `Category` tablosuna **yabancı anahtar** (bire-çok ilişki). Örnek veriler ve admin kullanıcısı eklendi; şifre SHA256 özeti olarak saklanıyor.
2. **Core** (`Entities/IEntity`, `EntityBase`, `EntityFramework/Abstract/IEntityRepository<T>`, `EntityFramework/Concrete/EfRepositoryBase`): Ortak parçalar. Repository'nin **sözleşmesi ve ortak kodu** burada. **Dispose** da burada.
3. **Entity** (`Concrete/*.cs`): Her tablo bir sınıf, her kolon bir property. Hepsi `EntityBase`'den **miras** alır.
4. **DTO** (`Concrete/*Dto.cs`): Ekrana giden ve ekrandan gelen veriyi taşıyan sade sınıflar.
5. **DataProvider** (`Abstract/I...DAL`, `Concrete/Context/YagizGulsenContext`, `Concrete/EntityFramework/Ef...DAL`): EF ile SQL Server'a bağlantı. Her tablonun DAL sözleşmesi ve onu **klasik şekilde implement** eden sınıfı var.
6. **Business**:
   - `Abstract`: servis sözleşmeleri (`IBaseService<TDto>`, `IProjectService` ...)
   - `ValidationRules`: FluentValidation kuralları
   - `Concrete`: Manager'lar (iş kuralları, doğrulama, Entity ↔ DTO dönüşümü)
7. **UI** (.aspx sayfalar): `Site.Master` + Anasayfa, Hakkımda, Projeler, Yetenekler, İletişim; `Admin/` altında giriş korumalı panel. Her şeyi **iş katmanından** ister.

---

## 4. Hocanın soruları ve cevapları

### DTO varken Entity'ye ne gerek var?
İkisinin görevi farklı:
- **Entity** veritabanı tablosunun birebir karşılığıdır. Entity Framework onunla çalışır; tabloya ne yazılacaksa Entity'de durur.
- **DTO** ekranın ihtiyacıdır: sadece gereken alanları taşır.

Projeden örnekler:
- `Admin` entity'sinde `PasswordHash` var. UI bunu hiç görmez, sadece `AdminLoginDto` (UserName, Password) kullanır.
- `ProjectDto`'da `CategoryName` var, ama `Project` tablosunda böyle bir kolon **yok**. İlişkiden (`Project.Category.Name`) doldurulur.
- `Message` kaydındaki `IsRead` ve `CreatedDate` değerlerini kullanıcı değil iş katmanı belirler (`MessageManager.Send`).

Yani Entity veritabanına göre, DTO ekrana göre şekillenir. Biri değişince diğeri bozulmaz.

### Teknolojiden bağımsız tarafını ispatla
1. Kodda `System.Data.Entity` (Entity Framework) sadece **3 dosyada** geçer: `EfRepositoryBase.cs`, `YagizGulsenContext.cs`, `YagizGulsenDbConfiguration.cs`. Visual Studio'da Ctrl+Shift+F ile aratıp gösterebilirsin. UI, Business, Entity ve DTO'da hiç yok.
2. `IEntityRepository<T>` ve `I...DAL` sözleşmelerinde SQL veya EF kodu yok, sadece "ne yapılacağı" yazıyor.
3. Manager'lardaki değişkenlerin tipi **interface**: `IProjectDAL _projectDAL`.
4. UI projesi DataProvider'a referans bile vermiyor, sadece Business ve DTO'yu tanıyor.
5. EF ayarı (SQL Server sağlayıcısı) Web.config'e değil, DataProvider içindeki `YagizGulsenDbConfiguration` sınıfına yazıldı.

**Test:** Yarın EF yerine başka bir teknoloji (örneğin NHibernate) kullanmak istersek:
`DataProvider/Concrete` altına yeni bir klasör açılır, aynı `I...DAL` sözleşmeleri orada implement edilir ve Manager'lardaki 7 adet `new Ef...DAL()` satırı ile using'leri değişir. **Entity, DTO ve UI'da tek satır değişmez.**

### Core katmanı neden var?
Bütün katmanların ortak kullandığı yapıları **bir kere** yazıp diğer katmanlarda direkt kullanmak için:
- `EntityBase` → Entity katmanındaki 6 sınıf bundan miras alır (Id alanını 6 kere yazmayız).
- `IEntityRepository<T>` ve `EfRepositoryBase` → ekle/sil/güncelle/listele kodu bir kere yazılır, DataProvider'daki 6 DAL miras alır.
- `IEntity` → Repository'nin sadece tablo sınıflarıyla çalışmasını garanti eder (`where T : class, IEntity, new()`).

Core hiçbir projeye referans vermez; diğer katmanlar onu kullanır. Başka bir projeye de aynen taşınabilir.

### Repository design pattern nedir, kodda nerede?
Veritabanı işlemlerini (listele, getir, ekle, güncelle, sil) **tek bir sınıfın arkasına** toplamaktır. Uygulamanın geri kalanı "bana projeleri ver" der, verinin nereden ve nasıl geldiğini bilmez.
- **Sözleşme:** `YagizGulsen.Core/EntityFramework/Abstract/IEntityRepository.cs`
- **Ortak uygulama:** `YagizGulsen.Core/EntityFramework/Concrete/EfRepositoryBase.cs`
- **Tabloya özel:** `YagizGulsen.DataProvider/Abstract/IProjectDAL.cs` ve `Concrete/EntityFramework/EfProjectDAL.cs`
- **Kullanım:** `YagizGulsen.Business/Concrete/*Manager.cs` (örn. `new EfProjectDAL()`)

Ortak kod generic (`<TEntity, TContext>`) yazıldığı için 6 tablo için aynı kod 6 kere yazılmadı. Tabloya özel işlem gerekirse o tablonun DAL'ına eklenir (örnek: `IMessageDAL.GetUnreadCount`).

### Interface neden new'lenemez? Biz neden new'ledik?
Interface sadece bir **sözleşmedir**: metotların adını söyler, gövdesi (kodu) yoktur. Çalıştırılacak kod olmadığı için `new IProjectDAL()` yazılamaz (derleyici hatası CS0144).

Biz şunu yazdık:
```csharp
IProjectDAL _projectDAL = new EfProjectDAL();            // Business
IProjectService projectService = new ProjectManager();   // UI
```
Burada new'lenen interface değil, onu **klasik şekilde implement eden sınıf** (`EfProjectDAL`, `ProjectManager`). Nesne, interface tipindeki değişkende tutuluyor. Böylece kod sadece sözleşmeyi tanır; arkadaki sınıf değişse bile kullanan kod değişmez.

### Miras (inheritance) nedir, projede nerede?
Bir sınıfın başka bir sınıfın özelliklerini ve metotlarını **hazır olarak devralmasıdır** (`:` işareti).
| Nerede | Ne kazandırıyor? |
|---|---|
| `Project : EntityBase` (bütün Entity'ler) | Id alanı tek yerde yazıldı |
| `EfProjectDAL : EfRepositoryBase<...>, IProjectDAL` | Class'tan **miras**, interface'i **implement** (tek satırda ikisi) |
| `YagizGulsenContext : DbContext` | EF'in bütün veritabanı yetenekleri |
| `ProjectValidator : AbstractValidator<ProjectDto>` | FluentValidation kural altyapısı |
| `Projects : AdminBasePage : Page` (Admin sayfaları) | Giriş kontrolü ve mesaj gösterme 7 sayfaya tek tek yazılmadı |
| `IProjectService : IBaseService<ProjectDto>` | Interface de interface'ten miras alır, CRUD metotları hazır gelir |

### Dispose nerede?
- `EfRepositoryBase.Dispose()` → DbContext'i (veritabanı bağlantısını) kapatır.
- Her Manager'ın `Dispose()` metodu → kullandığı DAL nesnelerini kapatır.
- UI'da her kullanım `using` bloğu içinde. Blok bitince Dispose otomatik çağrılır:
```csharp
using (IProjectService projectService = new ProjectManager())
{
    rptProjects.DataSource = projectService.GetAll();
    rptProjects.DataBind();
}   // ← burada ProjectManager.Dispose() → EfProjectDAL.Dispose() → DbContext.Dispose()
```

### FluentValidation (try-catch yerine)
Hatalı veri veritabanına **gönderilmeden önce** kurallarla kontrol edilir. Hata oluşmasını bekleyip try-catch ile yakalamaya gerek kalmaz.
- Kurallar: `YagizGulsen.Business/ValidationRules/*Validator.cs`
- Manager'lar Ekle/Güncelle'den önce `_validator.Validate(dto)` çağırır ve hataları **liste** olarak döner. Liste boşsa işlem başarılıdır.
- UI bu listeyi kırmızı kutuda gösterir. Örnek: İletişim formunu boş gönder → "Adınızı ve soyadınızı yazın.", "Geçerli bir e-posta adresi girin." ...
- Projede doğrulama için hiç try-catch yok. Sayıya çevirmede de `int.TryParse` kullanıldı.

### Migration ve Factory neden yok?
- **Migration:** Hocanın isteğiyle çıkarıldı. Tablolar SQL scriptiyle oluşturuluyor. `YagizGulsenContext` içinde `Database.SetInitializer<YagizGulsenContext>(null);` satırı EF'e "veritabanını oluşturma/değiştirme, sadece bağlan" der.
- **Factory:** Hocanın isteğiyle çıkarıldı. Nesneler bunun yerine Manager'larda klasik şekilde `new` ile oluşturuluyor.

### UI'da her şey iş katmanından mı geliyor?
Evet. UI projesinin referansları sadece **Business** ve **DTO**. Sayfalarda DbContext, SQL veya Entity yok. Her sayfa bir servis interface'i açıyor (`IProjectService`, `IMessageService` ...) ve DTO alıp veriyor.

---

## 5. Bir isteğin yolculuğu (örnek: Projeler sayfası)

```
Projects.aspx.cs (UI)
   → IProjectService.GetAll()                (Business sözleşmesi)
      → ProjectManager.GetAll()              (Business: sıralama + Entity→DTO dönüşümü)
         → IProjectDAL.GetAll()              (DataProvider sözleşmesi)
            → EfRepositoryBase.GetAll()      (Core: EfProjectDAL'ın miras aldığı Entity Framework kodu)
               → SQL Server: SELECT ... FROM Project
   ← List<ProjectDto>  → Repeater ile ekrana basılır
   ← using bitince Dispose zinciri bağlantıyı kapatır
```

---

## 6. Sayfalar

| Ziyaretçi | Yönetim paneli (giriş korumalı) |
|---|---|
| Anasayfa (`Default.aspx`): fotoğraflı giriş + sayılar + kayan yetenek bandı + son 2 proje | Panel: sayılar + son mesajlar |
| Hakkımda (`About.aspx`): fotoğraf + tanıtım yazısı | Hakkımda düzenleme |
| Projeler (`Projects.aspx`): kategori filtresi | Kategoriler / Projeler / Yetenekler: Ekle-Düzenle-Sil |
| Yetenekler (`Skills.aspx`): seviye çubuğu ve yüzde | Mesajlar: okundu işaretle, sil |
| İletişim (`Contact.aspx`): form → Message tablosu | Şifre değiştirme |

**İş kuralı örnekleri:** İçinde proje olan kategori silinemez (`CategoryManager.Delete`). Aynı isimde ikinci bir kategori veya yetenek eklenemez. Mevcut şifreyi bilmeyen kişi şifreyi değiştiremez (`AdminManager.ChangePassword`).

### Arayüz (UI) tasarımı
- Görünüm bir HTML/CSS portfolyo şablonundan uyarlandı: açık kâğıt zemin, Manrope başlıklar, Georgia italik vurgu kelimesi, fıstık yeşili kayan bant ve koyu iletişim bandı. Şablondaki örnek kişi ve projelerin yerine veritabanındaki bilgiler kondu.
- Hazır tema veya CSS kütüphanesi (Bootstrap vb.) yok. Tüm tasarım iki dosyada: `Content/site.css` (ziyaretçi tarafı) ve `Content/admin.css` (yönetim paneli, aynı renk ve fontlar).
- Yazı tipleri Manrope ve DM Sans, projenin içinde (`Content/fonts`). İnternet olmadan da çalışır ve Türkçe karakterleri destekler.
- Fotoğraf `About.ImageUrl` alanından gelir ve anasayfadaki eğik kartta ve Hakkımda sayfasında görünür. Fotoğraf yoksa baş harfler gösterilir. Logo (`yg.`) addan üretilir (`UiHelper.Initials`).
- Anasayfadaki sayılar (proje, teknoloji, kategori) veritabanındaki kayıtlardan sayılır; elle yazılmış sayı yok.
- Proje kartları: `Project.ImageUrl` doluysa ekran görüntüsü tarayıcı penceresi içinde, boşsa projenin adı kâğıt bir kartta gösterilir (`UiHelper.ProjectArt`). Zemin rengi projenin Id'sine göre 4 renkten biridir.
- Yetenek seviyesi veritabanında 0-100 arası sayıdır; Yetenekler sayfasında çubuk, yüzde ve kelime olarak gösterilir: İleri, İyi, Orta, Başlangıç (`UiHelper.LevelName`).
- Sekmeler arasında yumuşak geçiş var (`@view-transition`). Telefon ekranına uyumludur (responsive); telefonda menü ☰ düğmesiyle açılır.
- **Önemli:** Tasarım değişse de sayfalar veriyi yine yalnızca iş katmanındaki Manager sınıflarından alır.

### Güvenlik önlemleri
| Tehlike | Önlem | Nerede? |
|---|---|---|
| SQL enjeksiyonu | Elle SQL yazılmıyor, Entity Framework parametreli sorgu üretiyor | `EfRepositoryBase` |
| XSS (sayfaya kod sokma) | Ekrana basılan her metin encode ediliyor (`<%#: %>`); linkler yalnız http/https olabiliyor | `UiHelper`, `TextRules`, `*Validator` |
| Girişsiz panele girme | Bütün admin sayfaları giriş kontrolü olan sınıftan miras alıyor | `AdminBasePage` |
| Şifre deneme | 5 hatalı denemeden sonra giriş 5 dakika kapanıyor | `AttemptLimiter`, `Login.aspx.cs` |
| Mesaj yağmuru | Aynı bilgisayardan 10 dakikada en fazla 5 mesaj | `AttemptLimiter`, `Contact.aspx.cs` |
| Sahte form (CSRF) | Form oturuma bağlı (`ViewStateUserKey`), çerezler `SameSite` | `AdminBasePage`, `Web.config` |
| Oturum çalma | Girişte yeni bir anahtar üretiliyor, çerezler `HttpOnly` | `AdminSession` |
| Çıkıştan sonra "Geri" tuşu | Tarayıcı panel sayfalarını saklamıyor | `AdminBasePage` |
| F5 ile çift kayıt | Kayıttan sonra sayfa yönlendiriliyor | `AdminBasePage.RedirectWithSuccess` |
| Hata ekranında kod görünmesi | Kendi hata sayfalarımız var: `NotFound.aspx`, `Error.aspx` | `Web.config` > `customErrors` |

Geliştirirken hatanın ayrıntısını tarayıcıda görmek için `Web.config` içinde `customErrors mode="Off"` yapılabilir.

---

## 7. Poster için öneriler
- **Web sayfası:** Anasayfa ekran görüntüsü (fotoğraflı giriş + kayan yetenek bandı + Son projeler), Yönetim girişi ve Admin paneli (Projeler sayfası).
- **Visual Studio:** Solution Explorer'da 6 proje açık hâlde (Abstract / Concrete klasörleri görünsün).
- **Kod parçaları:**
  - `IEntityRepository<T>` + `EfRepositoryBase` + `EfProjectDAL` (Repository pattern)
  - `EfRepositoryBase.Dispose()` + UI'daki `using` bloğu (Dispose)
  - `ProjectValidator` (FluentValidation)
  - `Project : EntityBase` ve `AdminBasePage` (miras)
  - `IProjectDAL _projectDAL = new EfProjectDAL();` (interface ve klasik implement)
- **Mimari şeması:** Bölüm 2'deki referans tablosu (UI → Business → DataProvider → Entity → Core).
