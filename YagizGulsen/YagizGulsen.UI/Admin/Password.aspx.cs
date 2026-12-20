using System;
using System.Collections.Generic;
using YagizGulsen.Business.Abstract;
using YagizGulsen.Business.Concrete;
using YagizGulsen.DTO.Concrete;
using YagizGulsen.UI.Common;

namespace YagizGulsen.UI.Admin
{
    public partial class Password : AdminBasePage
    {
        protected void btnSave_Click(object sender, EventArgs e)
        {
            var dto = new AdminPasswordDto
            {
                UserName = AdminSession.UserName,
                CurrentPassword = txtCurrent.Text,
                NewPassword = txtNew.Text,
                NewPasswordRepeat = txtRepeat.Text
            };

            List<string> errors;
            using (IAdminService adminService = new AdminManager())
            {
                // Kontrolü ve şifrenin özetini (hash) almayı iş katmanı yapar
                errors = adminService.ChangePassword(dto);
            }

            if (errors.Count > 0)
            {
                ShowErrors(errors);
                return;
            }

            RedirectWithSuccess("Şifren değiştirildi.");
        }
    }
}
