using System;
using System.Collections.Generic;
using YagizGulsen.DTO.Concrete;

namespace YagizGulsen.Business.Abstract
{
    public interface IMessageService : IDisposable
    {
        List<MessageDto> GetAll();
        List<string> Send(MessageDto dto);   // İletişim formundan gelen mesajı kaydeder
        void MarkAsRead(int id);
        void Delete(int id);
        int GetUnreadCount();
    }
}
