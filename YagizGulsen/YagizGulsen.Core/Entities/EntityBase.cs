namespace YagizGulsen.Core.Entities
{
    // EntityBase: Bütün tablolarda ortak olan alan (Id) burada BİR KERE yazılır.
    // Entity katmanındaki sınıflar bu sınıftan MİRAS alır:  public class Project : EntityBase
    // Böylece Id alanını 6 tabloda tek tek yazmayız.
    // abstract olduğu için tek başına new'lenemez, sadece miras verilir.
    public abstract class EntityBase : IEntity
    {
        public int Id { get; set; }
    }
}
