using YagizGulsen.Core.EntityFramework.Concrete;
using YagizGulsen.DataProvider.Abstract;
using YagizGulsen.DataProvider.Concrete.Context;
using YagizGulsen.Entity.Concrete;

namespace YagizGulsen.DataProvider.Concrete.EntityFramework
{
    public class EfAdminDAL : EfRepositoryBase<Admin, YagizGulsenContext>, IAdminDAL
    {
    }
}
