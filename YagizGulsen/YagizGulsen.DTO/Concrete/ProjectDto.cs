namespace YagizGulsen.DTO.Concrete
{
    public class ProjectDto
    {
        public int Id { get; set; }
        public string Title { get; set; }
        public string Description { get; set; }
        public string ImageUrl { get; set; }
        public string ProjectUrl { get; set; }
        public int CategoryId { get; set; }

        // Project tablosunda "CategoryName" diye bir kolon YOKTUR.
        // Bu bilgi Category tablosuyla olan ilişkiden gelir ve ekranda göstermek için DTO'ya eklenir.
        // (Entity ile DTO'nun farkına güzel bir örnek)
        public string CategoryName { get; set; }
    }
}
