using System;
using System.Collections.Generic;
using System.Web.UI.WebControls;
using YagizGulsen.Business.Abstract;
using YagizGulsen.Business.Concrete;
using YagizGulsen.DTO.Concrete;
using YagizGulsen.UI.Common;

namespace YagizGulsen.UI.Admin
{
    public partial class Categories : AdminBasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCategories();
            }
        }

        private void LoadCategories()
        {
            // UI, DbContext'i veya SQL'i bilmez; listeyi iş katmanından ister
            using (ICategoryService categoryService = new CategoryManager())
            {
                rptCategories.DataSource = categoryService.GetAll();
                rptCategories.DataBind();
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            var dto = new CategoryDto
            {
                Id = ToInt(hfId.Value),
                Name = txtName.Text.Trim()
            };

            List<string> errors;
            using (ICategoryService categoryService = new CategoryManager())
            {
                // Id 0 ise yeni kayıt, değilse güncelleme
                errors = dto.Id == 0 ? categoryService.Add(dto) : categoryService.Update(dto);
            }

            if (errors.Count > 0)
            {
                ShowErrors(errors);
                return;
            }

            ShowSuccess(dto.Id == 0 ? "Kategori eklendi." : "Kategori güncellendi.");
            ClearForm();
            LoadCategories();
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ClearForm();
        }

        // Listedeki "Düzenle" ve "Sil" butonları
        protected void rptCategories_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int id = ToInt(Convert.ToString(e.CommandArgument));

            using (ICategoryService categoryService = new CategoryManager())
            {
                if (e.CommandName == "Duzenle")
                {
                    CategoryDto dto = categoryService.GetById(id);
                    if (dto != null)
                    {
                        hfId.Value = dto.Id.ToString();
                        txtName.Text = dto.Name;
                        ltlFormTitle.Text = "Kategoriyi düzenle";
                        btnSave.Text = "Güncelle";
                    }
                }
                else if (e.CommandName == "Sil")
                {
                    List<string> errors = categoryService.Delete(id);
                    if (errors.Count > 0)
                    {
                        ShowErrors(errors);
                    }
                    else
                    {
                        ShowSuccess("Kategori silindi.");
                        ClearForm();
                    }
                }
            }

            LoadCategories();
        }

        private void ClearForm()
        {
            hfId.Value = "0";
            txtName.Text = "";
            ltlFormTitle.Text = "Yeni kategori";
            btnSave.Text = "Kaydet";
        }
    }
}
