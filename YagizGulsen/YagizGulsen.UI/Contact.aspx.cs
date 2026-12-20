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

            // Mesaj gönderildikten sonra sayfa yeniden açılır ve teşekkür mesajı bir kez gösterilir
            if (Session["MessageSent"] != null)
            {
                ltlAlert.Text = UiHelper.SuccessNotice("Mesajın ulaştı, teşekkürler!");
                Session.Remove("MessageSent");
            }

            using (IAboutService aboutService = new AboutManager())
            {
                AboutDto about = aboutService.Get();

                lnkEmail.Text = HttpUtility.HtmlEncode(about.Email) + " &#8599;";
                lnkEmail.NavigateUrl = "mailto:" + about.Email;

                lnkGithub.Text = HttpUtility.HtmlEncode(UiHelper.ShortUrl(about.GithubUrl));
                lnkGithub.NavigateUrl = about.GithubUrl;
                pnlGithub.Visible = UiHelper.IsWebAddress(about.GithubUrl);
            }
        }

        protected void btnSend_Click(object sender, EventArgs e)
        {
            // Aynı bilgisayardan 10 dakikada en fazla 5 mesaj (mesaj yağmuruna karşı)
            if (AttemptLimiter.IsBlocked("message", 5))
            {
                ltlAlert.Text = UiHelper.ErrorNotice(new[] { "Kısa sürede çok fazla mesaj gönderdin. Biraz sonra yeniden dene." });
                return;
            }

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

            // Yönlendirme: F5'e basılınca aynı mesaj ikinci kez gönderilmesin
            AttemptLimiter.Add("message", 10);
            Session["MessageSent"] = true;
            Response.Redirect("~/Contact.aspx");
        }
    }
}
