using System.Data.Entity;
using System.Data.Entity.SqlServer;

namespace YagizGulsen.DataProvider.Concrete.Context
{
    // EF'e "veritabanı olarak SQL Server kullanıyoruz" bilgisini kod ile veriyoruz.
    // Bu ayarı Web.config'e yazmadığımız için UI projesi Entity Framework'ü hiç tanımaz
    // => teknolojiden bağımsızlık.
    // EF bu sınıfı, DbContext ile aynı projede olduğu için kendisi bulur.
    public class YagizGulsenDbConfiguration : DbConfiguration
    {
        public YagizGulsenDbConfiguration()
        {
            SetProviderServices(SqlProviderServices.ProviderInvariantName, SqlProviderServices.Instance);
        }
    }
}
