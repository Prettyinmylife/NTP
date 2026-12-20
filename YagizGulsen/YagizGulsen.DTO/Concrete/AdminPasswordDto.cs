namespace YagizGulsen.DTO.Concrete
{
    // "Şifre değiştir" ekranından gelen bilgiler.
    // Yeni şifre de veritabanına açık yazı olarak gitmez; özetini (hash) iş katmanı alır.
    public class AdminPasswordDto
    {
        public string UserName { get; set; }
        public string CurrentPassword { get; set; }
        public string NewPassword { get; set; }
        public string NewPasswordRepeat { get; set; }
    }
}
