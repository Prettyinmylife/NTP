using System;
using System.Collections.Generic;
using YagizGulsen.DTO.Concrete;

namespace YagizGulsen.Business.Abstract
{
    public interface IAboutService : IDisposable
    {
        AboutDto Get();                      // "Hakkımda" tek kayıttır
        List<string> Update(AboutDto dto);
    }
}
