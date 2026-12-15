using FluentValidation;
using YagizGulsen.DTO.Concrete;

namespace YagizGulsen.Business.ValidationRules
{
    // ===================== FLUENT VALIDATION =====================
    // Veri veritabanına kaydedilmeden ÖNCE kurallara göre kontrol edilir.
    // Hata oluşmasını bekleyip try-catch ile yakalamak yerine, hatalı veri hiç içeri alınmaz
    // ve kullanıcıya anlaşılır bir mesaj gösterilir.
    // AbstractValidator<CategoryDto> sınıfından MİRAS alıyoruz.
    public class CategoryValidator : AbstractValidator<CategoryDto>
    {
        public CategoryValidator()
        {
            // Bir alanda ilk hata bulununca o alanın diğer kurallarına bakılmaz
            CascadeMode = CascadeMode.StopOnFirstFailure;

            RuleFor(x => x.Name).NotEmpty().WithMessage("Kategori adı boş olamaz.")
                                .MaximumLength(50).WithMessage("Kategori adı en fazla 50 karakter olabilir.");
        }
    }
}
