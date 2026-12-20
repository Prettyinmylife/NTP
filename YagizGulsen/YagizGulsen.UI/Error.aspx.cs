using System;
using System.Web.UI;

namespace YagizGulsen.UI
{
    // Beklenmeyen bir hata olunca açılan sayfa (Web.config > customErrors).
    // Veritabanına hiç bağlanmaz; veritabanı kapalıyken bile açılabilmelidir.
    public partial class ErrorPage : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Response.StatusCode = 500;
            Response.TrySkipIisCustomErrors = true;
        }
    }
}
