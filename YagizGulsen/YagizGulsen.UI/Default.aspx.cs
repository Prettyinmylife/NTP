using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using System.Text;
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
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack)
            {
                return;
            }

            // UI veritabanını tanımaz. Bütün veriler İŞ KATMANINDAN (Business) DTO olarak gelir.
            // Interface new'lenemez; onu implement eden Manager sınıfını new'leyip interface tipinde tutuyoruz.
            // using bloğu bitince Dispose() otomatik çağrılır ve veritabanı bağlantısı kapanır.
            CultureInfo turkish = new CultureInfo("tr-TR");

            using (IAboutService aboutService = new AboutManager())
            {
                AboutDto about = aboutService.Get();

                ltlEyebrow.Text = (about.Title + " · Portfolyo").ToUpper(turkish);
                ltlFirstName.Text = UiHelper.FirstName(about.FullName);
                ltlDescription.Text = about.Description;
                ltlCaption.Text = HttpUtility.HtmlEncode((about.FullName ?? "").ToUpper(turkish)) + "<br />" +
                                  HttpUtility.HtmlEncode((about.Title ?? "").ToUpper(turkish));

                // Fotoğraf adresi veritabanında varsa kartta fotoğraf, yoksa baş harfler görünür
                string photo = UiHelper.ImagePath(about.ImageUrl);
                ltlPhoto.Text = photo != ""
                    ? "<img src=\"" + HttpUtility.HtmlAttributeEncode(photo) + "\" alt=\"" + HttpUtility.HtmlAttributeEncode(about.FullName) + "\" />"
                    : "<span class=\"portrait-initials\">" + HttpUtility.HtmlEncode(UiHelper.Initials(about.FullName).ToUpper(turkish)) + "</span>";
            }

            using (ISkillService skillService = new SkillManager())
            {
                List<SkillDto> skills = skillService.GetAll();
                ltlSkillTotal.Text = UiHelper.TwoDigits(skills.Count);

                // Kayan bant: yetenek adları geniş ekranı dolduracak kadar (3 kez) yazılır ve bu grup
                // iki kopya olur; bant yarısı kadar kayınca başa döner, böylece yazı boşluksuz akar.
                // İkinci kopya ekran okuyucuya okutulmaz (aria-hidden).
                var names = new StringBuilder();
                for (int round = 0; round < 3; round++)
                {
                    foreach (SkillDto skill in skills)
                    {
                        names.Append("<span>").Append(HttpUtility.HtmlEncode(skill.Name)).Append("</span>");
                    }
                }
                ltlTicker.Text = "<div class=\"ticker-group\">" + names + "</div>" +
                                 "<div class=\"ticker-group\" aria-hidden=\"true\">" + names + "</div>";
            }

            using (ICategoryService categoryService = new CategoryManager())
            {
                ltlCategoryTotal.Text = UiHelper.TwoDigits(categoryService.GetAll().Count);
            }

            using (IProjectService projectService = new ProjectManager())
            {
                List<ProjectDto> projects = projectService.GetAll();
                ltlProjectCount.Text = projects.Count.ToString();
                ltlProjectTotal.Text = UiHelper.TwoDigits(projects.Count);

                // Anasayfada en yeni iki proje
                rptProjects.DataSource = projects.Take(2).ToList();
                rptProjects.DataBind();
            }
        }
    }
}
