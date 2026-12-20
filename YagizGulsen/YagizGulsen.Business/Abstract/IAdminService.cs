using System;
using System.Collections.Generic;
using YagizGulsen.DTO.Concrete;

namespace YagizGulsen.Business.Abstract
{
    public interface IAdminService : IDisposable
    {
        // Hata listesi boş dönerse giriş başarılıdır
        List<string> Login(AdminLoginDto dto);

        // Mevcut şifre doğruysa yenisiyle değiştirir; hata listesi boşsa başarılıdır
        List<string> ChangePassword(AdminPasswordDto dto);
    }
}
