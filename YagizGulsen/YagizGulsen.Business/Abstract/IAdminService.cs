using System;
using System.Collections.Generic;
using YagizGulsen.DTO.Concrete;

namespace YagizGulsen.Business.Abstract
{
    public interface IAdminService : IDisposable
    {
        // Hata listesi boş dönerse giriş başarılıdır
        List<string> Login(AdminLoginDto dto);
    }
}
