using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using YagizGulsen.Business.Abstract;
using YagizGulsen.Business.Concrete;
using YagizGulsen.DTO.Concrete;
using YagizGulsen.UI.Common;

namespace YagizGulsen.UI
{
    public partial class _Default : Page
    {
        // Fotoğraf varsa hero bölümü iki sütunlu olur
        protected string HeroCss { get; private set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack)
            {
                return;
            }

            // UI veritabanını tanımaz. Bütün veriler İŞ KATMANINDAN (Business) DTO olarak gelir.
            // Interface new'lenemez; onu implement eden Manager sınıfını new'leyip interface tipinde tutuyoruz.
            // using bloğu bitince Dispose() otomatik çağrılır ve veritabanı bağlantısı kapanır.
            using (IAboutService aboutService = new AboutManager())
            {
                AboutDto about = aboutService.Get();

                ltlHeroName.Text = UiHelper.HeroName(about.FullName);
                ltlTitleTop.Text = about.Title;
                ltlTitle.Text = about.Title;
                ltlDescription.Text = about.Description;

                lnkEmail.Text = HttpUtility.HtmlEncode(about.Email);
                lnkEmail.NavigateUrl = "mailto:" + about.Email;

                lnkGithub.Text = HttpUtility.HtmlEncode(UiHelper.ShortUrl(about.GithubUrl));
                lnkGithub.NavigateUrl = about.GithubUrl;

                if (!string.IsNullOrWhiteSpace(about.ImageUrl))
                {
                    HeroCss = "has-photo";
                    ltlPhoto.Text = "<figure class=\"hero-photo\"><img src=\"" + HttpUtility.HtmlAttributeEncode(about.ImageUrl) +
                                    "\" alt=\"" + HttpUtility.HtmlAttributeEncode(about.FullName) + "\" /></figure>";
                }
            }

            using (ISkillService skillService = new SkillManager())
            {
                rptSkills.DataSource = skillService.GetAll();
                rptSkills.DataBind();
            }

            using (IProjectService projectService = new ProjectManager())
            {
                List<ProjectDto> projects = projectService.GetAll();
                string count = projects.Count.ToString("00");
                ltlProjectCount.Text = count;
                ltlAllProjects.Text = count;

                rptProjects.DataSource = projects.Take(3).ToList();
                rptProjects.DataBind();
            }
        }
    }
}
