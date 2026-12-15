using System;
using System.Collections.Generic;
using System.Data.Entity;
using System.Linq;
using System.Linq.Expressions;
using YagizGulsen.Core.Entities;
using YagizGulsen.Core.EntityFramework.Abstract;

namespace YagizGulsen.Core.EntityFramework.Concrete
{
    // ===================== REPOSITORY DESIGN PATTERN (uygulama) =====================
    // IEntityRepository sözleşmesini Entity Framework ile BİR KERE yazıyoruz.
    // DataProvider'daki EfProjectDAL, EfSkillDAL ... bu sınıftan miras alır, kodu tekrar yazmaz.
    //   TEntity  -> hangi tablo?       (Project, Skill, Message ...)
    //   TContext -> hangi veritabanı?  (YagizGulsenContext)
    // Bu iki bilgi dışarıdan geldiği için bu sınıf başka bir projede de aynen kullanılabilir.
    public class EfRepositoryBase<TEntity, TContext> : IEntityRepository<TEntity>
        where TEntity : class, IEntity, new()
        where TContext : DbContext, new()
    {
        // protected: miras alan DAL sınıfları özel sorgularında aynı bağlantıyı kullanabilir
        protected readonly TContext _context = new TContext();

        // Filtre verilmezse bütün kayıtlar, verilirse şarta uyan kayıtlar gelir.
        // Örn: GetAll()  veya  GetAll(p => p.CategoryId == 3)
        public IList<TEntity> GetAll(Expression<Func<TEntity, bool>> filter = null)
        {
            return filter == null
                ? _context.Set<TEntity>().ToList()
                : _context.Set<TEntity>().Where(filter).ToList();
        }

        // Şarta uyan tek kaydı getirir, kayıt yoksa null döner. Örn: Get(p => p.Id == 5)
        public TEntity Get(Expression<Func<TEntity, bool>> filter)
        {
            return _context.Set<TEntity>().SingleOrDefault(filter);
        }

        public void Add(TEntity entity)
        {
            _context.Set<TEntity>().Add(entity);
            _context.SaveChanges();
        }

        public void Update(TEntity entity)
        {
            _context.Entry(entity).State = EntityState.Modified;
            _context.SaveChanges();
        }

        public void Delete(TEntity entity)
        {
            _context.Set<TEntity>().Remove(entity);
            _context.SaveChanges();
        }

        // ===================== DISPOSE =====================
        // İş bitince veritabanı bağlantısını (DbContext) kapatır, kaynakları serbest bırakır.
        // using (...) { } bloğu bittiğinde bu metot otomatik olarak çağrılır.
        public void Dispose()
        {
            _context.Dispose();
        }
    }
}
