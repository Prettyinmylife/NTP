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
            if (!IsPostBack && Session["AdminUser"] != null)
            {
                Response.Redirect("~/Admin/Default.aspx");
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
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
                ltlAlert.Text = UiHelper.ErrorNotice(errors);
                return;
            }

            // Giriş başarılı: kullanıcı adını oturuma (Session) yazıyoruz
            Session["AdminUser"] = dto.UserName;
            Response.Redirect("~/Admin/Default.aspx");
        }
    }
}
