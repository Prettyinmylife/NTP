using YagizGulsen.Core.Entities;

namespace YagizGulsen.Entity.Concrete
{
    // Entity = veritabanındaki tablonun C# karşılığı. Her property bir kolondur.
    // About tablosu: "Hakkımda" bilgileri (sitede tek kayıt bulunur).
    // EntityBase'den miras aldığı için Id alanı otomatik olarak gelir.
    public class About : EntityBase
    {
        public string FullName { get; set; }
        public string Title { get; set; }
        public string Description { get; set; }
        public string ImageUrl { get; set; }
        public string Email { get; set; }
        public string GithubUrl { get; set; }
    }
}
