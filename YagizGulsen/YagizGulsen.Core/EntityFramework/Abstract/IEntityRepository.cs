using System;
using System.Collections.Generic;
using System.Linq.Expressions;
using YagizGulsen.Core.Entities;

namespace YagizGulsen.Core.EntityFramework.Abstract
{
    // ===================== REPOSITORY DESIGN PATTERN (sözleşme) =====================
    // Veritabanı işlemleri (listele, getir, ekle, güncelle, sil) bu interface'te tanımlanır.
    // <T> (generic) sayesinde tek interface bütün tablolar için çalışır.
    // Dikkat: using satırlarında Entity Framework YOK. Burada sadece "ne yapılacağı" yazar,
    // "hangi teknolojiyle yapılacağı" yazmaz => teknolojiden bağımsız kod.
    //
    // where T : class, IEntity, new()
    //   class   -> T bir sınıf olmalı
    //   IEntity -> T bir tablo sınıfı olmalı
    //   new()   -> T new'lenebilen bir sınıf olmalı (interface veya abstract class verilemez)
    public interface IEntityRepository<T> : IDisposable where T : class, IEntity, new()
    {
        IList<T> GetAll(Expression<Func<T, bool>> filter = null);
        T Get(Expression<Func<T, bool>> filter);
        void Add(T entity);
        void Update(T entity);
        void Delete(T entity);
    }
}
