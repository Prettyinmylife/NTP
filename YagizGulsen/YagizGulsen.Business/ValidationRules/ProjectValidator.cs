using FluentValidation;
using YagizGulsen.DTO.Concrete;

namespace YagizGulsen.Business.ValidationRules
{
    public class ProjectValidator : AbstractValidator<ProjectDto>
    {
        public ProjectValidator()
        {
            CascadeMode = CascadeMode.StopOnFirstFailure;

            RuleFor(x => x.Title).NotEmpty().WithMessage("Proje başlığı boş olamaz.")
                                 .MaximumLength(100).WithMessage("Proje başlığı en fazla 100 karakter olabilir.");

            RuleFor(x => x.Description).NotEmpty().WithMessage("Proje açıklaması boş olamaz.")
                                       .MinimumLength(10).WithMessage("Proje açıklaması en az 10 karakter olmalı.")
                                       .MaximumLength(1000).WithMessage("Proje açıklaması en fazla 1000 karakter olabilir.");

            RuleFor(x => x.CategoryId).GreaterThan(0).WithMessage("Lütfen bir kategori seçin.");

            RuleFor(x => x.ImageUrl).MaximumLength(300).WithMessage("Resim adresi en fazla 300 karakter olabilir.")
                                    .Must(TextRules.IsEmptyOrImageAddress).WithMessage("Resim adresi https:// ile ya da Content/ ile başlamalı.");

            RuleFor(x => x.ProjectUrl).MaximumLength(300).WithMessage("Proje linki en fazla 300 karakter olabilir.")
                                      .Must(TextRules.IsEmptyOrWebAddress).WithMessage("Proje linki http:// veya https:// ile başlamalı.");
        }
    }
}
