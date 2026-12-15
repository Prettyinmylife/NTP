namespace YagizGulsen.DTO.Concrete
{
    // Giriş ekranından gelen bilgiler.
    // Entity'deki Admin sınıfında "PasswordHash" vardır; o alan UI'a hiç gönderilmez.
    // UI sadece kullanıcının yazdığı kullanıcı adı ve şifreyi taşır.
    public class AdminLoginDto
    {
        public string UserName { get; set; }
        public string Password { get; set; }
    }
}
