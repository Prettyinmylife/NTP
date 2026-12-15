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
    public class AboutManager : IAboutService
    {
        private readonly IAboutDAL _aboutDAL = new EfAboutDAL();
        private readonly AboutValidator _validator = new AboutValidator();

        // "Hakkımda" tablosunda tek kayıt vardır; yoksa boş bir DTO döner
        public AboutDto Get()
        {
            About about = _aboutDAL.GetAll().FirstOrDefault();
            if (about == null)
            {
                return new AboutDto();
            }

            return new AboutDto
            {
                Id = about.Id,
                FullName = about.FullName,
                Title = about.Title,
                Description = about.Description,
                ImageUrl = about.ImageUrl,
                Email = about.Email,
                GithubUrl = about.GithubUrl
            };
        }

        public List<string> Update(AboutDto dto)
        {
            List<string> errors = _validator.Validate(dto).Errors.Select(e => e.ErrorMessage).ToList();
            if (errors.Count > 0)
            {
                return errors;
            }

            About about = _aboutDAL.GetAll().FirstOrDefault();
            bool isNew = about == null;
            if (isNew)
            {
                about = new About();
            }

            about.FullName = dto.FullName;
            about.Title = dto.Title;
            about.Description = dto.Description;
            about.ImageUrl = dto.ImageUrl;
            about.Email = dto.Email;
            about.GithubUrl = dto.GithubUrl;

            if (isNew)
            {
                _aboutDAL.Add(about);
            }
            else
            {
                _aboutDAL.Update(about);
            }
            return errors;
        }

        // DISPOSE
        public void Dispose()
        {
            _aboutDAL.Dispose();
        }
    }
}
