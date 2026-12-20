using System;
using System.Collections.Generic;
using System.Linq;
using System.Security.Cryptography;
using System.Text;
using YagizGulsen.Business.Abstract;
using YagizGulsen.Business.ValidationRules;
using YagizGulsen.DataProvider.Abstract;
using YagizGulsen.DataProvider.Concrete.EntityFramework;
using YagizGulsen.DTO.Concrete;
using YagizGulsen.Entity.Concrete;

namespace YagizGulsen.Business.Concrete
{
    public class AdminManager : IAdminService
    {
        private readonly IAdminDAL _adminDAL = new EfAdminDAL();
        private readonly AdminLoginValidator _validator = new AdminLoginValidator();
        private readonly AdminPasswordValidator _passwordValidator = new AdminPasswordValidator();

        public List<string> Login(AdminLoginDto dto)
        {
            List<string> errors = _validator.Validate(dto).Errors.Select(e => e.ErrorMessage).ToList();
            if (errors.Count > 0)
            {
                return errors;
            }

            // Girilen şifrenin özeti (hash) alınır ve veritabanındaki özetle karşılaştırılır
            string passwordHash = ComputeSha256(dto.Password);
            Admin admin = _adminDAL.Get(a => a.UserName == dto.UserName && a.PasswordHash == passwordHash);

            if (admin == null)
            {
                errors.Add("Kullanıcı adı veya şifre hatalı.");
            }
            return errors;
        }

        public List<string> ChangePassword(AdminPasswordDto dto)
        {
            List<string> errors = _passwordValidator.Validate(dto).Errors.Select(e => e.ErrorMessage).ToList();
            if (errors.Count > 0)
            {
                return errors;
            }

            // İŞ KURALI: mevcut şifreyi bilmeyen kişi (örn. açık kalmış bir oturumu bulan) şifreyi değiştiremez
            string currentHash = ComputeSha256(dto.CurrentPassword);
            Admin admin = _adminDAL.Get(a => a.UserName == dto.UserName && a.PasswordHash == currentHash);
            if (admin == null)
            {
                errors.Add("Mevcut şifre hatalı.");
                return errors;
            }

            admin.PasswordHash = ComputeSha256(dto.NewPassword);
            _adminDAL.Update(admin);
            return errors;
        }

        // Şifre veritabanında açık yazı olarak değil, SHA256 özeti olarak saklanır.
        // Örn: "123456" -> "8D969EEF6ECAD3C29A3A629280E686CF0C3F5D5A86AFF3CA12020C923ADC6C92"
        private static string ComputeSha256(string text)
        {
            using (SHA256 sha256 = SHA256.Create())
            {
                byte[] bytes = sha256.ComputeHash(Encoding.UTF8.GetBytes(text));
                return BitConverter.ToString(bytes).Replace("-", "");
            }
        }

        // DISPOSE
        public void Dispose()
        {
            _adminDAL.Dispose();
        }
    }
}
