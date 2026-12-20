using FluentValidation;
using YagizGulsen.DTO.Concrete;

namespace YagizGulsen.Business.ValidationRules
{
    public class AdminPasswordValidator : AbstractValidator<AdminPasswordDto>
    {
        public AdminPasswordValidator()
        {
            CascadeMode = CascadeMode.StopOnFirstFailure;

            RuleFor(x => x.CurrentPassword).NotEmpty().WithMessage("Mevcut şifreni yaz.");

            RuleFor(x => x.NewPassword).NotEmpty().WithMessage("Yeni şifreyi yaz.")
                                       .MinimumLength(8).WithMessage("Yeni şifre en az 8 karakter olmalı.")
                                       .Matches("[A-Za-z]").WithMessage("Yeni şifrede en az bir harf olmalı.")
                                       .Matches("[0-9]").WithMessage("Yeni şifrede en az bir rakam olmalı.")
                                       .NotEqual(x => x.CurrentPassword).WithMessage("Yeni şifre eskisiyle aynı olamaz.");

            RuleFor(x => x.NewPasswordRepeat).Equal(x => x.NewPassword).WithMessage("Yeni şifreler birbirini tutmuyor.");
        }
    }
}
