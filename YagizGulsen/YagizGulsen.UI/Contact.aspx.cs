using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using YagizGulsen.Business.Abstract;
using YagizGulsen.Business.Concrete;
using YagizGulsen.DTO.Concrete;
using YagizGulsen.UI.Common;

namespace YagizGulsen.UI
{
    public partial class Contact : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack)
            {
                return;
            }

            using (IAboutService aboutService = new AboutManager())
            {
                AboutDto about = aboutService.Get();

                lnkEmail.Text = HttpUtility.HtmlEncode(about.Email);
                lnkEmail.NavigateUrl = "mailto:" + about.Email;

                lnkGithub.Text = HttpUtility.HtmlEncode(UiHelper.ShortUrl(about.GithubUrl)) + " &#8599;";
                lnkGithub.NavigateUrl = about.GithubUrl;
            }
        }

        protected void btnSend_Click(object sender, EventArgs e)
        {
            var dto = new MessageDto
            {
                FullName = txtFullName.Text.Trim(),
                Email = txtEmail.Text.Trim(),
                Subject = txtSubject.Text.Trim(),
                Content = txtContent.Text.Trim()
            };

            List<string> errors;
            using (IMessageService messageService = new MessageManager())
            {
                // Kontrolü iş katmanı FluentValidation ile yapar; burada try-catch yok.
                errors = messageService.Send(dto);
            }

            if (errors.Count > 0)
            {
                ltlAlert.Text = UiHelper.ErrorNotice(errors);
                return;
            }

            ltlAlert.Text = UiHelper.SuccessNotice("Mesajın ulaştı, teşekkürler!");
            txtFullName.Text = "";
            txtEmail.Text = "";
            txtSubject.Text = "";
            txtContent.Text = "";
        }
    }
}
