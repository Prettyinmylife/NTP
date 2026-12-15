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
    public class ProjectManager : IProjectService
    {
        // Interface new'lenemez; onu implement eden EfProjectDAL new'lenir ve interface tipinde tutulur.
        private readonly IProjectDAL _projectDAL = new EfProjectDAL();
        private readonly ProjectValidator _validator = new ProjectValidator();

        // En yeni proje en üstte
        public List<ProjectDto> GetAll()
        {
            return _projectDAL.GetAll()
                              .OrderByDescending(p => p.Id)
                              .Select(ToDto)
                              .ToList();
        }

        public List<ProjectDto> GetByCategory(int categoryId)
        {
            return _projectDAL.GetAll(p => p.CategoryId == categoryId)
                              .OrderByDescending(p => p.Id)
                              .Select(ToDto)
                              .ToList();
        }

        public ProjectDto GetById(int id)
        {
            Project project = _projectDAL.Get(p => p.Id == id);
            return project == null ? null : ToDto(project);
        }

        public List<string> Add(ProjectDto dto)
        {
            List<string> errors = Validate(dto);
            if (errors.Count > 0)
            {
                return errors;
            }

            var project = new Project
            {
                Title = dto.Title,
                Description = dto.Description,
                ImageUrl = dto.ImageUrl,
                ProjectUrl = dto.ProjectUrl,
                CategoryId = dto.CategoryId
            };
            _projectDAL.Add(project);
            return errors;
        }

        public List<string> Update(ProjectDto dto)
        {
            List<string> errors = Validate(dto);
            if (errors.Count > 0)
            {
                return errors;
            }

            Project project = _projectDAL.Get(p => p.Id == dto.Id);
            if (project == null)
            {
                errors.Add("Proje bulunamadı.");
                return errors;
            }

            project.Title = dto.Title;
            project.Description = dto.Description;
            project.ImageUrl = dto.ImageUrl;
            project.ProjectUrl = dto.ProjectUrl;
            project.CategoryId = dto.CategoryId;
            _projectDAL.Update(project);
            return errors;
        }

        public List<string> Delete(int id)
        {
            Project project = _projectDAL.Get(p => p.Id == id);
            if (project != null)
            {
                _projectDAL.Delete(project);
            }
            return new List<string>();
        }

        private List<string> Validate(ProjectDto dto)
        {
            return _validator.Validate(dto).Errors.Select(e => e.ErrorMessage).ToList();
        }

        // Entity -> DTO dönüşümü
        private static ProjectDto ToDto(Project project)
        {
            return new ProjectDto
            {
                Id = project.Id,
                Title = project.Title,
                Description = project.Description,
                ImageUrl = project.ImageUrl,
                ProjectUrl = project.ProjectUrl,
                CategoryId = project.CategoryId,
                // Kategori adı ilişkiden (foreign key) gelir: Project -> Category -> Name
                CategoryName = project.Category != null ? project.Category.Name : ""
            };
        }

        // DISPOSE
        public void Dispose()
        {
            _projectDAL.Dispose();
        }
    }
}
