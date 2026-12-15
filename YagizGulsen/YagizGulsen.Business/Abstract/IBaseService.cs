using System;
using System.Collections.Generic;

namespace YagizGulsen.Business.Abstract
{
    // Bütün servislerde ortak olan işlemler (CRUD) bu sözleşmede toplanır.
    // TDto: UI'a giden / UI'dan gelen DTO tipi. UI hiçbir zaman Entity görmez.
    // Ekle / Güncelle / Sil geriye HATA LİSTESİ döner: liste boşsa işlem başarılıdır.
    // (Hata fırlatıp try-catch ile yakalamak yerine)
    public interface IBaseService<TDto> : IDisposable
    {
        List<TDto> GetAll();
        TDto GetById(int id);
        List<string> Add(TDto dto);
        List<string> Update(TDto dto);
        List<string> Delete(int id);
    }
}
