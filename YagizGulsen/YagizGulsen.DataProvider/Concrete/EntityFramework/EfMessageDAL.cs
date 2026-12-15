using System.Linq;
using YagizGulsen.Core.EntityFramework.Concrete;
using YagizGulsen.DataProvider.Abstract;
using YagizGulsen.DataProvider.Concrete.Context;
using YagizGulsen.Entity.Concrete;

namespace YagizGulsen.DataProvider.Concrete.EntityFramework
{
    public class EfMessageDAL : EfRepositoryBase<Message, YagizGulsenContext>, IMessageDAL
    {
        // Okunmamış mesajları listeye çekmeden, sayısını doğrudan SQL Server'a saydırır
        public int GetUnreadCount()
        {
            return _context.Messages.Count(m => !m.IsRead);
        }
    }
}
