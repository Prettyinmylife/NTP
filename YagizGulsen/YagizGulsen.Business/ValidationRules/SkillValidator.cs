using FluentValidation;
using YagizGulsen.DTO.Concrete;

namespace YagizGulsen.Business.ValidationRules
{
    public class SkillValidator : AbstractValidator<SkillDto>
    {
        public SkillValidator()
        {
            CascadeMode = CascadeMode.StopOnFirstFailure;

            RuleFor(x => x.Name).NotEmpty().WithMessage("Yetenek adı boş olamaz.")
                                .MaximumLength(50).WithMessage("Yetenek adı en fazla 50 karakter olabilir.");

            RuleFor(x => x.Level).InclusiveBetween(0, 100).WithMessage("Seviye 0 ile 100 arasında bir sayı olmalı.");
        }
    }
}
