using System;
using System.Collections.Generic;
using System.Linq;
using YagizGulsen.Business.Abstract;
using YagizGulsen.Business.ValidationRules;
using YagizGulsen.DataProvider.Abstract;
using YagizGulsen.DataProvider.Concrete.EntityFramework;
using YagizGulsen.DTO.Concrete;
using YagizGulsen.Entity.Concrete;

namespace YagizGulsen.Business.Concrete
{
    public class MessageManager : IMessageService
    {
        private readonly IMessageDAL _messageDAL = new EfMessageDAL();
        private readonly MessageValidator _validator = new MessageValidator();

        // En yeni mesaj en üstte
        public List<MessageDto> GetAll()
        {
            return _messageDAL.GetAll()
                              .OrderByDescending(m => m.CreatedDate)
                              .Select(ToDto)
                              .ToList();
        }

        public List<string> Send(MessageDto dto)
        {
            List<string> errors = _validator.Validate(dto).Errors.Select(e => e.ErrorMessage).ToList();
            if (errors.Count > 0)
            {
                return errors;
            }

            var message = new Message
            {
                FullName = dto.FullName,
                Email = dto.Email,
                Subject = dto.Subject,
                Content = dto.Content,
                IsRead = false,              // İŞ KURALI: yeni mesaj okunmamış başlar
                CreatedDate = DateTime.Now   // İŞ KURALI: tarih kullanıcıdan alınmaz, sistem verir
            };
            _messageDAL.Add(message);
            return errors;
        }

        public void MarkAsRead(int id)
        {
            Message message = _messageDAL.Get(m => m.Id == id);
            if (message != null)
            {
                message.IsRead = true;
                _messageDAL.Update(message);
            }
        }

        public void Delete(int id)
        {
            Message message = _messageDAL.Get(m => m.Id == id);
            if (message != null)
            {
                _messageDAL.Delete(message);
            }
        }

        public int GetUnreadCount()
        {
            return _messageDAL.GetUnreadCount();
        }

        private static MessageDto ToDto(Message message)
        {
            return new MessageDto
            {
                Id = message.Id,
                FullName = message.FullName,
                Email = message.Email,
                Subject = message.Subject,
                Content = message.Content,
                IsRead = message.IsRead,
                CreatedDate = message.CreatedDate
            };
        }

        // DISPOSE
        public void Dispose()
        {
            _messageDAL.Dispose();
        }
    }
}
