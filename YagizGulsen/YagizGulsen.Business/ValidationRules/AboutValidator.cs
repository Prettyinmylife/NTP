using FluentValidation;
using YagizGulsen.DTO.Concrete;

namespace YagizGulsen.Business.ValidationRules
{
    public class AboutValidator : AbstractValidator<AboutDto>
    {
        public AboutValidator()
        {
            CascadeMode = CascadeMode.StopOnFirstFailure;

            RuleFor(x => x.FullName).NotEmpty().WithMessage("Ad soyad boş olamaz.")
                                    .MaximumLength(100).WithMessage("Ad soyad en fazla 100 karakter olabilir.");

            RuleFor(x => x.Title).NotEmpty().WithMessage("Ünvan boş olamaz.")
                                 .MaximumLength(100).WithMessage("Ünvan en fazla 100 karakter olabilir.");

            RuleFor(x => x.Description).NotEmpty().WithMessage("Açıklama boş olamaz.")
                                       .MaximumLength(2000).WithMessage("Açıklama en fazla 2000 karakter olabilir.");

            RuleFor(x => x.Email).NotEmpty().WithMessage("E-posta boş olamaz.")
                                 .EmailAddress().WithMessage("Geçerli bir e-posta adresi girin.")
                                 .MaximumLength(100).WithMessage("E-posta en fazla 100 karakter olabilir.");

            RuleFor(x => x.ImageUrl).MaximumLength(300).WithMessage("Fotoğraf adresi en fazla 300 karakter olabilir.")
                                    .Must(TextRules.IsEmptyOrImageAddress).WithMessage("Fotoğraf adresi https:// ile ya da Content/ ile başlamalı.");

            RuleFor(x => x.GithubUrl).MaximumLength(300).WithMessage("GitHub adresi en fazla 300 karakter olabilir.")
                                     .Must(TextRules.IsEmptyOrWebAddress).WithMessage("GitHub adresi http:// veya https:// ile başlamalı.");
        }
    }
}
