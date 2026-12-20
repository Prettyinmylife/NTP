using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using YagizGulsen.Business.Abstract;
using YagizGulsen.Business.Concrete;
using YagizGulsen.DTO.Concrete;
using YagizGulsen.UI.Common;

namespace YagizGulsen.UI
{
    public partial class Projects : Page
    {
        // Adres çubuğundaki ?kategori=3 değeri (yoksa 0 = tümü)
        protected int SelectedCategoryId { get; private set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            int categoryId;
            int.TryParse(Request.QueryString["kategori"], out categoryId);
            SelectedCategoryId = categoryId;

            List<ProjectDto> allProjects;
            List<ProjectDto> projects;
            using (IProjectService projectService = new ProjectManager())
            {
                allProjects = projectService.GetAll();
                projects = SelectedCategoryId == 0
                    ? allProjects
                    : projectService.GetByCategory(SelectedCategoryId);
            }

            List<CategoryDto> categories;
            using (ICategoryService categoryService = new CategoryManager())
            {
                categories = categoryService.GetAll();
            }

            // Adrese elle yazılmış, var olmayan bir kategori numarası gelirse bütün projeler gösterilir
            if (!categories.Any(c => c.Id == SelectedCategoryId))
            {
                SelectedCategoryId = 0;
                projects = allProjects;
            }

            // Filtrede her kategorinin yanında kaç proje olduğu yazar
            rptCategories.DataSource = categories
                .Select(c => new { c.Id, c.Name, Count = allProjects.Count(p => p.CategoryId == c.Id) })
                .ToList();
            rptCategories.DataBind();
            ltlAllCount.Text = allProjects.Count.ToString();

            rptProjects.DataSource = projects;
            rptProjects.DataBind();
            ltlShownCount.Text = UiHelper.TwoDigits(projects.Count);
            pnlEmpty.Visible = projects.Count == 0;
        }
    }
}
