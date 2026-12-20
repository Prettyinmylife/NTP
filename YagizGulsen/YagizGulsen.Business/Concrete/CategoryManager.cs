using System.Collections.Generic;
using System.Linq;
using YagizGulsen.Business.Abstract;
using YagizGulsen.Business.ValidationRules;
using YagizGulsen.DataProvider.Abstract;
using YagizGulsen.DataProvider.Concrete.EntityFramework;
using YagizGulsen.DTO.Concrete;
using YagizGulsen.Entity.Concrete;

namespace YagizGulsen.Business.Concrete
{
    // İŞ KATMANI: UI sadece bu sınıflarla konuşur. Kurallar, doğrulama ve Entity <-> DTO dönüşümü burada yapılır.
    // ICategoryService sözleşmesini klasik şekilde implement ediyoruz.
    public class CategoryManager : ICategoryService
    {
        // ICategoryDAL bir interface'tir; gövdesi olmadığı için "new ICategoryDAL()" yazılamaz.
        // Bu yüzden onu implement eden EfCategoryDAL sınıfını new'leyip, interface tipindeki değişkende tutuyoruz.
        private readonly ICategoryDAL _categoryDAL = new EfCategoryDAL();
        private readonly IProjectDAL _projectDAL = new EfProjectDAL();
        private readonly CategoryValidator _validator = new CategoryValidator();

        public List<CategoryDto> GetAll()
        {
            return _categoryDAL.GetAll().Select(ToDto).ToList();
        }

        public CategoryDto GetById(int id)
        {
            Category category = _categoryDAL.Get(c => c.Id == id);
            return category == null ? null : ToDto(category);
        }

        public List<string> Add(CategoryDto dto)
        {
            List<string> errors = Validate(dto);
            if (errors.Count > 0)
            {
                return errors;
            }

            _categoryDAL.Add(new Category { Name = dto.Name });
            return errors;
        }

        public List<string> Update(CategoryDto dto)
        {
            List<string> errors = Validate(dto);
            if (errors.Count > 0)
            {
                return errors;
            }

            Category category = _categoryDAL.Get(c => c.Id == dto.Id);
            if (category == null)
            {
                errors.Add("Kategori bulunamadı.");
                return errors;
            }

            category.Name = dto.Name;
            _categoryDAL.Update(category);
            return errors;
        }

        public List<string> Delete(int id)
        {
            var errors = new List<string>();

            // İŞ KURALI: İçinde proje bulunan kategori silinemez.
            if (_projectDAL.GetAll(p => p.CategoryId == id).Count > 0)
            {
                errors.Add("Bu kategoride projeler var. Önce projeleri silin veya başka kategoriye taşıyın.");
                return errors;
            }

            Category category = _categoryDAL.Get(c => c.Id == id);
            if (category != null)
            {
                _categoryDAL.Delete(category);
            }
            return errors;
        }

        // Önce FluentValidation kuralları, sonra veritabanına bakılan iş kuralı. Hatalar liste olarak döner.
        private List<string> Validate(CategoryDto dto)
        {
            List<string> errors = _validator.Validate(dto).Errors.Select(e => e.ErrorMessage).ToList();

            // İŞ KURALI: Aynı isimde iki kategori olamaz (kaydın kendisi hariç).
            if (errors.Count == 0 && _categoryDAL.GetAll(c => c.Name == dto.Name && c.Id != dto.Id).Count > 0)
            {
                errors.Add("Bu isimde bir kategori zaten var.");
            }
            return errors;
        }

        // Entity -> DTO dönüşümü
        private static CategoryDto ToDto(Category category)
        {
            return new CategoryDto
            {
                Id = category.Id,
                Name = category.Name
            };
        }

        // DISPOSE: Manager kapatılınca kullandığı DAL nesnelerini (ve içlerindeki DbContext'i) de kapatır.
        public void Dispose()
        {
            _categoryDAL.Dispose();
            _projectDAL.Dispose();
        }
    }
}
