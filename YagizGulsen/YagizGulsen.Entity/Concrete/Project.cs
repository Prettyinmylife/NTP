using YagizGulsen.Core.Entities;

namespace YagizGulsen.Entity.Concrete
{
    // Project tablosu: Portfolyodaki projeler.
    // CategoryId yabancı anahtardır (foreign key): her proje bir kategoriye bağlıdır.
    public class Project : EntityBase
    {
        public string Title { get; set; }
        public string Description { get; set; }
        public string ImageUrl { get; set; }
        public string ProjectUrl { get; set; }
        public int CategoryId { get; set; }

        // İlişki (navigation property): Projenin kategorisine buradan ulaşılır.
        // virtual olduğu için Entity Framework kategoriyi ihtiyaç olduğunda kendisi yükler.
        public virtual Category Category { get; set; }
    }
}
