using YagizGulsen.Core.EntityFramework.Concrete;
using YagizGulsen.DataProvider.Abstract;
using YagizGulsen.DataProvider.Concrete.Context;
using YagizGulsen.Entity.Concrete;

namespace YagizGulsen.DataProvider.Concrete.EntityFramework
{
    // Bu tek satırda hem MİRAS hem IMPLEMENT var:
    //   EfRepositoryBase<...> bir class     -> miras alınır (hazır kod gelir)
    //   IProjectDAL           bir interface -> implement edilir (sözleşmeye uyulur)
    // Başka bir teknolojiye geçilirse bu klasörün yanına yeni bir klasör açılır,
    // aynı IProjectDAL orada yeniden implement edilir.
    public class EfProjectDAL : EfRepositoryBase<Project, YagizGulsenContext>, IProjectDAL
    {
    }
}
