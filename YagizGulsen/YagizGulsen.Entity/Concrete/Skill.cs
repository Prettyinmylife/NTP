using YagizGulsen.Core.Entities;

namespace YagizGulsen.Entity.Concrete
{
    // Skill tablosu: Yetenekler ve seviyeleri (0-100)
    public class Skill : EntityBase
    {
        public string Name { get; set; }
        public int Level { get; set; }
    }
}
