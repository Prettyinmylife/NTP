using FluentValidation;
using YagizGulsen.DTO.Concrete;

namespace YagizGulsen.Business.ValidationRules
{
    public class MessageValidator : AbstractValidator<MessageDto>
    {
        public MessageValidator()
        {
            CascadeMode = CascadeMode.StopOnFirstFailure;

            RuleFor(x => x.FullName).NotEmpty().WithMessage("Adınızı ve soyadınızı yazın.")
                                    .MaximumLength(100).WithMessage("Ad soyad en fazla 100 karakter olabilir.")
                                    .Must(TextRules.HasNoHtmlTag).WithMessage("Ad soyad alanına HTML etiketi (<...>) yazılamaz.");

            RuleFor(x => x.Email).NotEmpty().WithMessage("E-posta adresinizi yazın.")
                                 .EmailAddress().WithMessage("Geçerli bir e-posta adresi girin.")
                                 .MaximumLength(100).WithMessage("E-posta en fazla 100 karakter olabilir.");

            RuleFor(x => x.Subject).NotEmpty().WithMessage("Konu boş olamaz.")
                                   .MaximumLength(150).WithMessage("Konu en fazla 150 karakter olabilir.")
                                   .Must(TextRules.HasNoHtmlTag).WithMessage("Konu alanına HTML etiketi (<...>) yazılamaz.");

            RuleFor(x => x.Content).NotEmpty().WithMessage("Mesaj boş olamaz.")
                                   .MinimumLength(10).WithMessage("Mesaj en az 10 karakter olmalı.")
                                   .MaximumLength(2000).WithMessage("Mesaj en fazla 2000 karakter olabilir.")
                                   .Must(TextRules.HasNoHtmlTag).WithMessage("Mesaj alanına HTML etiketi (<...>) yazılamaz.");
        }
    }
}
