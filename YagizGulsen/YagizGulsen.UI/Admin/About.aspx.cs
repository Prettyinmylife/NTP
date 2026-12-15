using System;
using System.Collections.Generic;
using YagizGulsen.Business.Abstract;
using YagizGulsen.Business.Concrete;
using YagizGulsen.DTO.Concrete;
using YagizGulsen.UI.Common;

namespace YagizGulsen.UI.Admin
{
    public partial class About : AdminBasePage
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
                txtFullName.Text = about.FullName;
                txtTitle.Text = about.Title;
                txtDescription.Text = about.Description;
                txtEmail.Text = about.Email;
                txtGithubUrl.Text = about.GithubUrl;
                txtImageUrl.Text = about.ImageUrl;
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            var dto = new AboutDto
            {
                FullName = txtFullName.Text.Trim(),
                Title = txtTitle.Text.Trim(),
                Description = txtDescription.Text.Trim(),
                Email = txtEmail.Text.Trim(),
                GithubUrl = txtGithubUrl.Text.Trim(),
                ImageUrl = txtImageUrl.Text.Trim()
            };

            List<string> errors;
            using (IAboutService aboutService = new AboutManager())
            {
                errors = aboutService.Update(dto);
            }

            if (errors.Count > 0)
            {
                ShowErrors(errors);
            }
            else
            {
                ShowSuccess("Hakkımda bilgileri kaydedildi.");
            }
        }
    }
}
