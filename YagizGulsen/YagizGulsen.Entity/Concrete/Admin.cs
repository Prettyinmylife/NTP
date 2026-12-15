using YagizGulsen.Core.Entities;

namespace YagizGulsen.Entity.Concrete
{
    // Admin tablosu: Yönetim paneline giriş yapan kullanıcı.
    // PasswordHash: Şifrenin kendisi değil, SHA256 özeti saklanır.
    // Bu alan hiçbir zaman UI'a gönderilmez (UI sadece AdminLoginDto görür).
    public class Admin : EntityBase
    {
        public string UserName { get; set; }
        public string PasswordHash { get; set; }
    }
}
