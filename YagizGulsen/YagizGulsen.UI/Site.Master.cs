using System;
using System.Web;
using System.Web.UI;
using YagizGulsen.Business.Abstract;
using YagizGulsen.Business.Concrete;
using YagizGulsen.DTO.Concrete;

namespace YagizGulsen.UI
{
    // Ziyaretçi sayfalarının ortak şablonu (menü + alt bilgi)
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Menüdeki isim ve alt bilgideki iletişim bilgileri de iş katmanından gelir
            using (IAboutService aboutService = new AboutManager())
            {
                AboutDto about = aboutService.Get();
                string name = string.IsNullOrWhiteSpace(about.FullName) ? "Portfolyo" : about.FullName;

                ltlBrand.Text = name;
                ltlFooterName.Text = name;
                Page.Title = name + " — " + Page.Title;

                lnkFooterEmail.Text = HttpUtility.HtmlEncode(about.Email);
                lnkFooterEmail.NavigateUrl = "mailto:" + about.Email;
                lnkFooterEmail.Visible = !string.IsNullOrWhiteSpace(about.Email);

                lnkFooterGithub.Text = "GitHub &#8599;";
                lnkFooterGithub.NavigateUrl = about.GithubUrl;
                lnkFooterGithub.Visible = !string.IsNullOrWhiteSpace(about.GithubUrl);
            }
        }
    }
}
