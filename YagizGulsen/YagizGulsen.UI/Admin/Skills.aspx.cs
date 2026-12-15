using System;
using System.Collections.Generic;
using System.Web.UI.WebControls;
using YagizGulsen.Business.Abstract;
using YagizGulsen.Business.Concrete;
using YagizGulsen.DTO.Concrete;
using YagizGulsen.UI.Common;

namespace YagizGulsen.UI.Admin
{
    public partial class Skills : AdminBasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadSkills();
            }
        }

        private void LoadSkills()
        {
            using (ISkillService skillService = new SkillManager())
            {
                rptSkills.DataSource = skillService.GetAll();
                rptSkills.DataBind();
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            var dto = new SkillDto
            {
                Id = ToInt(hfId.Value),
                Name = txtName.Text.Trim(),
                // Sayı girilmezse -1 olur ve FluentValidation "0-100 arası olmalı" der
                Level = ToInt(txtLevel.Text.Trim(), -1)
            };

            List<string> errors;
            using (ISkillService skillService = new SkillManager())
            {
                errors = dto.Id == 0 ? skillService.Add(dto) : skillService.Update(dto);
            }

            if (errors.Count > 0)
            {
                ShowErrors(errors);
                return;
            }

            ShowSuccess(dto.Id == 0 ? "Yetenek eklendi." : "Yetenek güncellendi.");
            ClearForm();
            LoadSkills();
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ClearForm();
        }

        protected void rptSkills_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int id = ToInt(Convert.ToString(e.CommandArgument));

            using (ISkillService skillService = new SkillManager())
            {
                if (e.CommandName == "Duzenle")
                {
                    SkillDto dto = skillService.GetById(id);
                    if (dto != null)
                    {
                        hfId.Value = dto.Id.ToString();
                        txtName.Text = dto.Name;
                        txtLevel.Text = dto.Level.ToString();
                        ltlFormTitle.Text = "Yeteneği düzenle";
                        btnSave.Text = "Güncelle";
                    }
                }
                else if (e.CommandName == "Sil")
                {
                    skillService.Delete(id);
                    ShowSuccess("Yetenek silindi.");
                    ClearForm();
                }
            }

            LoadSkills();
        }

        private void ClearForm()
        {
            hfId.Value = "0";
            txtName.Text = "";
            txtLevel.Text = "";
            ltlFormTitle.Text = "Yeni yetenek";
            btnSave.Text = "Kaydet";
        }
    }
}
