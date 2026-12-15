namespace YagizGulsen.DTO.Concrete
{
    // DTO (Data Transfer Object): Katmanlar arasında (Business <-> UI) veri taşıyan sade sınıf.
    // UI hiçbir zaman Entity'yi görmez; ekrana giden ve ekrandan gelen veri hep DTO'dur.
    public class AboutDto
    {
        public int Id { get; set; }
        public string FullName { get; set; }
        public string Title { get; set; }
        public string Description { get; set; }
        public string ImageUrl { get; set; }
        public string Email { get; set; }
        public string GithubUrl { get; set; }
    }
}
