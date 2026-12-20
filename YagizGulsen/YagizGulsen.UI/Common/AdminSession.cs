using System;
using System.Web;
using System.Web.SessionState;

namespace YagizGulsen.UI.Common
{
    // Yönetim paneli oturumu: giriş yap, kontrol et, çıkış yap.
    // Oturum bilgisi (Session) sunucuda, anahtarı ise ziyaretçinin çerezinde durur.
    // İkisi birbirini tutmuyorsa giriş yapılmamış sayılır. Böylece başkasının önceden
    // hazırladığı bir oturum numarasıyla panele girilemez (session fixation önlemi).
    public static class AdminSession
    {
        private const string TokenName = "AdminToken";

        private static HttpSessionState Session
        {
            get { return HttpContext.Current.Session; }
        }

        public static string UserName
        {
            get { return Convert.ToString(Session["AdminUser"]); }
        }

        public static bool IsActive()
        {
            HttpCookie cookie = HttpContext.Current.Request.Cookies[TokenName];
            return Session["AdminUser"] != null &&
                   cookie != null &&
                   cookie.Value == Convert.ToString(Session[TokenName]);
        }

        public static void Start(string userName)
        {
            string token = Guid.NewGuid().ToString("N");
            Session.Clear();
            Session["AdminUser"] = userName;
            Session[TokenName] = token;

            // HttpOnly: JavaScript bu çerezi okuyamaz. SameSite: başka siteden gelen isteğe eklenmez.
            HttpContext.Current.Response.Cookies.Add(new HttpCookie(TokenName, token)
            {
                HttpOnly = true,
                SameSite = SameSiteMode.Lax
            });
        }

        public static void End()
        {
            Session.Clear();
            Session.Abandon();
            HttpContext.Current.Response.Cookies.Add(new HttpCookie(TokenName, "") { Expires = DateTime.Now.AddDays(-1) });
        }
    }
}
