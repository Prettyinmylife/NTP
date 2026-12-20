using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace YagizGulsen.UI.Common
{
    // ===================== MİRAS (INHERITANCE) ÖRNEĞİ =====================
    // Normalde her .aspx sayfası System.Web.UI.Page sınıfından miras alır.
    // Admin sayfaları ise bu sınıftan miras alır:  public partial class Projects : AdminBasePage
    // AdminBasePage de Page'den miras aldığı için admin sayfaları hem Page'in bütün özelliklerini
    // hem de burada yazdığımız ortak kodları (giriş kontrolü, mesaj gösterme) hazır olarak kullanır.
    // Böylece "giriş yapılmış mı?" kontrolünü 7 sayfaya tek tek yazmayız.
    public class AdminBasePage : Page
    {
        protected override void OnInit(EventArgs e)
        {
            // Giriş yapılmamışsa admin sayfası açılmaz, giriş ekranına yönlendirilir
            if (!AdminSession.IsActive())
            {
                Response.Redirect("~/Admin/Login.aspx");
            }

            // Form bu oturuma bağlanır: başka bir sitede hazırlanmış sahte form kabul edilmez (CSRF önlemi)
            ViewStateUserKey = Session.SessionID;

            // Tarayıcı admin sayfalarını saklamaz: çıkıştan sonra "Geri" tuşu eski sayfayı gösteremez
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.Cache.SetNoStore();

            base.OnInit(e);
        }

        protected override void OnLoad(EventArgs e)
        {
            // Yönlendirmeden önce bırakılan başarı mesajı varsa bir kez gösterilir
            if (!IsPostBack && Session["SuccessMessage"] != null)
            {
                ShowSuccess(Convert.ToString(Session["SuccessMessage"]));
                Session.Remove("SuccessMessage");
            }
            base.OnLoad(e);
        }

        // İş katmanından gelen hata listesini ekranın sağ üstünde gösterir
        protected void ShowErrors(List<string> errors)
        {
            SetAlert(UiHelper.ErrorNotice(errors));
        }

        // Kayıt başarılıysa sayfa yeniden açılır ve mesaj orada gösterilir.
        // Yönlendirme yapılmasaydı F5'e basınca form tekrar gönderilir ve aynı kayıt ikinci kez eklenirdi.
        protected void RedirectWithSuccess(string message)
        {
            Session["SuccessMessage"] = message;
            Response.Redirect(Request.Path);
        }

        private void ShowSuccess(string message)
        {
            SetAlert(UiHelper.SuccessNotice(message));
        }

        private void SetAlert(string html)
        {
            var literal = Master.FindControl("ltlAlert") as Literal;
            if (literal != null)
            {
                literal.Text = html;
            }
        }

        // TextBox / HiddenField içindeki yazıyı sayıya çevirir.
        // Çevrilemezse hata fırlatmaz, defaultValue döner (try-catch gerekmez).
        protected static int ToInt(string text, int defaultValue = 0)
        {
            int number;
            return int.TryParse(text, out number) ? number : defaultValue;
        }
    }
}
