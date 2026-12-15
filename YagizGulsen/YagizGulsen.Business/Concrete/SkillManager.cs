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
    public class SkillManager : ISkillService
    {
        private readonly ISkillDAL _skillDAL = new EfSkillDAL();
        private readonly SkillValidator _validator = new SkillValidator();

        // Seviyesi en yüksek yetenek en üstte
        public List<SkillDto> GetAll()
        {
            return _skillDAL.GetAll()
                            .OrderByDescending(s => s.Level)
                            .Select(ToDto)
                            .ToList();
        }

        public SkillDto GetById(int id)
        {
            Skill skill = _skillDAL.Get(s => s.Id == id);
            return skill == null ? null : ToDto(skill);
        }

        public List<string> Add(SkillDto dto)
        {
            List<string> errors = Validate(dto);
            if (errors.Count > 0)
            {
                return errors;
            }

            _skillDAL.Add(new Skill { Name = dto.Name, Level = dto.Level });
            return errors;
        }

        public List<string> Update(SkillDto dto)
        {
            List<string> errors = Validate(dto);
            if (errors.Count > 0)
            {
                return errors;
            }

            Skill skill = _skillDAL.Get(s => s.Id == dto.Id);
            if (skill == null)
            {
                errors.Add("Yetenek bulunamadı.");
                return errors;
            }

            skill.Name = dto.Name;
            skill.Level = dto.Level;
            _skillDAL.Update(skill);
            return errors;
        }

        public List<string> Delete(int id)
        {
            Skill skill = _skillDAL.Get(s => s.Id == id);
            if (skill != null)
            {
                _skillDAL.Delete(skill);
            }
            return new List<string>();
        }

        private List<string> Validate(SkillDto dto)
        {
            return _validator.Validate(dto).Errors.Select(e => e.ErrorMessage).ToList();
        }

        private static SkillDto ToDto(Skill skill)
        {
            return new SkillDto
            {
                Id = skill.Id,
                Name = skill.Name,
                Level = skill.Level
            };
        }

        // DISPOSE
        public void Dispose()
        {
            _skillDAL.Dispose();
        }
    }
}
