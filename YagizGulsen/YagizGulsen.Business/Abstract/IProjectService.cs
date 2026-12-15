using System.Collections.Generic;
using YagizGulsen.DTO.Concrete;

namespace YagizGulsen.Business.Abstract
{
    public interface IProjectService : IBaseService<ProjectDto>
    {
        // CRUD'a ek olarak projelere özel metot: kategoriye göre projeler
        List<ProjectDto> GetByCategory(int categoryId);
    }
}
