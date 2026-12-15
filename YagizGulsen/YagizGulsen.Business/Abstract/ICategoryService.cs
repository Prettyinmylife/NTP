using YagizGulsen.DTO.Concrete;

namespace YagizGulsen.Business.Abstract
{
    // Interface de interface'ten miras alabilir:
    // ICategoryService, IBaseService'teki bütün CRUD metotlarını hazır olarak alır.
    public interface ICategoryService : IBaseService<CategoryDto>
    {
    }
}
