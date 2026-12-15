namespace YagizGulsen.Core.Entities
{
    // IEntity: "Bu sınıf bir veritabanı tablosudur" diyen sözleşmedir (interface).
    // Interface sadece kural koyar, gövdesi (kodu) yoktur; bu yüzden new'lenemez.
    // Repository sadece IEntity olan sınıflarla çalışır (bkz. IEntityRepository<T>).
    public interface IEntity
    {
        int Id { get; set; }
    }
}
