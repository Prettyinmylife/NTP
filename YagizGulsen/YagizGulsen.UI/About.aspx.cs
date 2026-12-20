using System;
using System.Globalization;
using System.Web;
using System.Web.UI;
using YagizGulsen.Business.Abstract;
using YagizGulsen.Business.Concrete;
using YagizGulsen.DTO.Concrete;
using YagizGulsen.UI.Common;

namespace YagizGulsen.UI
{
    // Hakkımda sayfası: fotoğraf, isim ve tanıtım yazısı About tablosundan gelir
    public partial class About : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack)
            {
                return;
            }

            CultureInfo turkish = new CultureInfo("tr-TR");

            using (IAboutService aboutService = new AboutManager())
            {
                AboutDto about = aboutService.Get();

                ltlFirstName.Text = UiHelper.FirstName(about.FullName);
                ltlDescription.Text = about.Description;
                ltlCaption.Text = HttpUtility.HtmlEncode((about.FullName ?? "").ToUpper(turkish)) + "<br />" +
                                  HttpUtility.HtmlEncode((about.Title ?? "").ToUpper(turkish));

                string photo = UiHelper.ImagePath(about.ImageUrl);
                ltlPhoto.Text = photo != ""
                    ? "<img src=\"" + HttpUtility.HtmlAttributeEncode(photo) + "\" alt=\"" + HttpUtility.HtmlAttributeEncode(about.FullName) + "\" />"
                    : "<span class=\"portrait-initials\">" + HttpUtility.HtmlEncode(UiHelper.Initials(about.FullName).ToUpper(turkish)) + "</span>";
            }
        }
    }
}
