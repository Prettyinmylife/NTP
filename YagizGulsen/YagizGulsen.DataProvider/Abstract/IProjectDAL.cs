using YagizGulsen.Core.EntityFramework.Abstract;
using YagizGulsen.Entity.Concrete;

namespace YagizGulsen.DataProvider.Abstract
{
    // DAL = Data Access Layer (veri erişim katmanı).
    // Interface, interface'ten MİRAS alır: ekle, sil, güncelle, listele metotları hazır gelir.
    // Project tablosuna özel bir işlem gerekirse buraya yazılır (örnek: IMessageDAL).
    public interface IProjectDAL : IEntityRepository<Project>
    {
    }
}
