using System;
using System.Collections.Generic;
using System.Web.UI;
using YagizGulsen.Business.Abstract;
using YagizGulsen.Business.Concrete;
using YagizGulsen.DTO.Concrete;
using YagizGulsen.UI.Common;

namespace YagizGulsen.UI.Admin
{
    // Giriş sayfası AdminBasePage'den değil, normal Page'den miras alır
    // (yoksa giriş yapmadan giriş sayfası da açılamazdı).
    public partial class Login : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Zaten giriş yapılmışsa direkt panele git
            if (!IsPostBack && AdminSession.IsActive())
            {
                Response.Redirect("~/Admin/Default.aspx");
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            // Art arda 5 hatalı denemeden sonra giriş 5 dakika kapanır (şifre deneme saldırısına karşı)
            if (AttemptLimiter.IsBlocked("login", 5))
            {
                ltlAlert.Text = UiHelper.ErrorNotice(new[] { "Çok fazla hatalı deneme yapıldı. 5 dakika sonra yeniden dene." });
                return;
            }

            var dto = new AdminLoginDto
            {
                UserName = txtUserName.Text.Trim(),
                Password = txtPassword.Text
            };

            List<string> errors;
            using (IAdminService adminService = new AdminManager())
            {
                errors = adminService.Login(dto);
            }

            if (errors.Count > 0)
            {
                AttemptLimiter.Add("login", 5);
                ltlAlert.Text = UiHelper.ErrorNotice(errors);
                return;
            }

            // Giriş başarılı: sayaç sıfırlanır ve oturum başlar
            AttemptLimiter.Clear("login");
            AdminSession.Start(dto.UserName);
            Response.Redirect("~/Admin/Default.aspx");
        }
    }
}
