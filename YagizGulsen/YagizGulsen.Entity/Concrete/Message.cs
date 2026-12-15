using System;
using YagizGulsen.Core.Entities;

namespace YagizGulsen.Entity.Concrete
{
    // Message tablosu: İletişim formundan gelen mesajlar
    public class Message : EntityBase
    {
        public string FullName { get; set; }
        public string Email { get; set; }
        public string Subject { get; set; }
        public string Content { get; set; }
        public bool IsRead { get; set; }
        public DateTime CreatedDate { get; set; }
    }
}
