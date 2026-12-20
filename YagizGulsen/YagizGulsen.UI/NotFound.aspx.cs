using System;
using System.Web.UI;

namespace YagizGulsen.UI
{
    // Olmayan bir adres yazılınca açılan sayfa (Web.config > customErrors).
    // Veritabanına hiç bağlanmaz; veritabanı kapalıyken bile açılabilmelidir.
    public partial class NotFound : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Response.StatusCode = 404;
            Response.TrySkipIisCustomErrors = true;
        }
    }
}
