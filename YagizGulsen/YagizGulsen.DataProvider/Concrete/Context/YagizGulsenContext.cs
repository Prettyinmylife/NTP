using System.Data.Entity;
using System.Data.Entity.ModelConfiguration.Conventions;
using YagizGulsen.Entity.Concrete;

namespace YagizGulsen.DataProvider.Concrete.Context
{
    // DbContext: Entity Framework'ün SQL Server ile konuştuğu sınıftır.
    // Bağlantı bilgisi UI projesindeki Web.config dosyasında bulunan
    // "YagizGulsenConnection" isimli connection string'den okunur.
    public class YagizGulsenContext : DbContext
    {
        static YagizGulsenContext()
        {
            // MIGRATION KULLANMIYORUZ.
            // Veritabanı ve tablolar SQL Server'da (Database/YagizGulsenDb.sql) oluşturuldu.
            // null vererek EF'e "veritabanını sen oluşturma / değiştirme, sadece bağlan" diyoruz.
            Database.SetInitializer<YagizGulsenContext>(null);
        }

        public YagizGulsenContext() : base("name=YagizGulsenConnection")
        {
        }

        // Her DbSet, SQL Server'daki bir tabloyu temsil eder.
        public DbSet<About> Abouts { get; set; }
        public DbSet<Category> Categories { get; set; }
        public DbSet<Project> Projects { get; set; }
        public DbSet<Skill> Skills { get; set; }
        public DbSet<Message> Messages { get; set; }
        public DbSet<Admin> Admins { get; set; }

        protected override void OnModelCreating(DbModelBuilder modelBuilder)
        {
            // EF tablo adlarını çoğul yapmasın: "Projects" değil, SQL'deki gibi "Project" kalsın.
            modelBuilder.Conventions.Remove<PluralizingTableNameConvention>();
        }
    }
}
