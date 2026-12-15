using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace YagizGulsen.UI.Common
{
    // ===================== MİRAS (INHERITANCE) ÖRNEĞİ =====================
    // Normalde her .aspx sayfası System.Web.UI.Page sınıfından miras alır.
    // Admin sayfaları ise bu sınıftan miras alır:  public partial class Projects : AdminBasePage
    // AdminBasePage de Page'den miras aldığı için admin sayfaları hem Page'in bütün özelliklerini
    // hem de burada yazdığımız ortak kodları (giriş kontrolü, mesaj gösterme) hazır olarak kullanır.
    // Böylece "giriş yapılmış mı?" kontrolünü 6 sayfaya tek tek yazmayız.
    public class AdminBasePage : Page
    {
        protected override void OnInit(EventArgs e)
        {
            // Giriş yapılmamışsa admin sayfası açılmaz, giriş ekranına yönlendirilir
            if (Session["AdminUser"] == null)
            {
                Response.Redirect("~/Admin/Login.aspx");
            }
            base.OnInit(e);
        }

        // İş katmanından gelen hata listesini ekranın sağ üstünde gösterir
        protected void ShowErrors(List<string> errors)
        {
            SetAlert(UiHelper.ErrorNotice(errors));
        }

        // Başarılı işlem mesajını gösterir (birkaç saniye sonra kendiliğinden kaybolur)
        protected void ShowSuccess(string message)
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
