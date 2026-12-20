using System;
using System.Web;
using System.Web.UI;
using YagizGulsen.Business.Abstract;
using YagizGulsen.Business.Concrete;
using YagizGulsen.DTO.Concrete;
using YagizGulsen.UI.Common;

namespace YagizGulsen.UI
{
    // Ziyaretçi sayfalarının ortak şablonu (menü + alt bilgi)
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Logodaki baş harfler ve alt bilgideki iletişim bilgileri de iş katmanından gelir
            using (IAboutService aboutService = new AboutManager())
            {
                AboutDto about = aboutService.Get();
                string name = string.IsNullOrWhiteSpace(about.FullName) ? "Portfolyo" : about.FullName;

                ltlLogo.Text = UiHelper.Initials(name);
                ltlFooterLogo.Text = ltlLogo.Text;
                ltlFooterName.Text = name;
                Page.Title = name + " — " + Page.Title;
                Page.MetaDescription = name + ", " + about.Title + ". Projeler, yetenekler ve iletişim bilgileri.";

                lnkFooterGithub.Text = "GitHub &#8599;";
                lnkFooterGithub.NavigateUrl = about.GithubUrl;
                lnkFooterGithub.Visible = UiHelper.IsWebAddress(about.GithubUrl);

                lnkFooterEmail.Text = "E-posta &#8599;";
                lnkFooterEmail.NavigateUrl = "mailto:" + about.Email;
                lnkFooterEmail.Visible = !string.IsNullOrWhiteSpace(about.Email);
            }
        }
    }
}
