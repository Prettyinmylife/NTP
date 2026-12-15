using YagizGulsen.Core.EntityFramework.Abstract;
using YagizGulsen.Entity.Concrete;

namespace YagizGulsen.DataProvider.Abstract
{
    public interface IMessageDAL : IEntityRepository<Message>
    {
        // Message tablosuna özel işlem: ortak sözleşmede yok, sadece burada var
        int GetUnreadCount();
    }
}
