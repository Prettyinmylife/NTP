using System;
using System.Collections.Generic;
using System.Web.UI.WebControls;
using YagizGulsen.Business.Abstract;
using YagizGulsen.Business.Concrete;
using YagizGulsen.DTO.Concrete;
using YagizGulsen.UI.Common;

namespace YagizGulsen.UI.Admin
{
    public partial class Projects : AdminBasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCategories();
                LoadProjects();
            }
        }

        // Kategori açılır listesi (Category tablosu)
        private void LoadCategories()
        {
            using (ICategoryService categoryService = new CategoryManager())
            {
                ddlCategory.DataSource = categoryService.GetAll();
                ddlCategory.DataTextField = "Name";
                ddlCategory.DataValueField = "Id";
                ddlCategory.DataBind();
            }
            ddlCategory.Items.Insert(0, new ListItem("-- Kategori seçin --", "0"));
        }

        private void LoadProjects()
        {
            using (IProjectService projectService = new ProjectManager())
            {
                rptProjects.DataSource = projectService.GetAll();
                rptProjects.DataBind();
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            var dto = new ProjectDto
            {
                Id = ToInt(hfId.Value),
                Title = txtTitle.Text.Trim(),
                Description = txtDescription.Text.Trim(),
                CategoryId = ToInt(ddlCategory.SelectedValue),
                ProjectUrl = txtProjectUrl.Text.Trim(),
                ImageUrl = txtImageUrl.Text.Trim()
            };

            List<string> errors;
            using (IProjectService projectService = new ProjectManager())
            {
                errors = dto.Id == 0 ? projectService.Add(dto) : projectService.Update(dto);
            }

            if (errors.Count > 0)
            {
                ShowErrors(errors);
                return;
            }

            RedirectWithSuccess(dto.Id == 0 ? "Proje eklendi." : "Proje güncellendi.");
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ClearForm();
        }

        protected void rptProjects_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int id = ToInt(Convert.ToString(e.CommandArgument));

            using (IProjectService projectService = new ProjectManager())
            {
                if (e.CommandName == "Duzenle")
                {
                    ProjectDto dto = projectService.GetById(id);
                    if (dto != null)
                    {
                        LoadCategories();   // liste açıkken eklenen kategoriler de seçilebilsin
                        hfId.Value = dto.Id.ToString();
                        txtTitle.Text = dto.Title;
                        txtDescription.Text = dto.Description;
                        txtProjectUrl.Text = dto.ProjectUrl;
                        txtImageUrl.Text = dto.ImageUrl;
                        ddlCategory.SelectedValue = dto.CategoryId.ToString();
                        ltlFormTitle.Text = "Projeyi düzenle";
                        btnSave.Text = "Güncelle";
                    }
                }
                else if (e.CommandName == "Sil")
                {
                    projectService.Delete(id);
                }
            }

            if (e.CommandName == "Sil")
            {
                RedirectWithSuccess("Proje silindi.");
            }

            LoadProjects();
        }

        private void ClearForm()
        {
            hfId.Value = "0";
            txtTitle.Text = "";
            txtDescription.Text = "";
            txtProjectUrl.Text = "";
            txtImageUrl.Text = "";
            ddlCategory.SelectedIndex = 0;
            ltlFormTitle.Text = "Yeni proje";
            btnSave.Text = "Kaydet";
        }
    }
}
