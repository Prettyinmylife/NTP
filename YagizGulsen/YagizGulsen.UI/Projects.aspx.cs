using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using YagizGulsen.Business.Abstract;
using YagizGulsen.Business.Concrete;
using YagizGulsen.DTO.Concrete;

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

            // Filtrede her kategorinin yanında kaç proje olduğu yazar
            using (ICategoryService categoryService = new CategoryManager())
            {
                rptCategories.DataSource = categoryService.GetAll()
                    .Select(c => new { c.Id, c.Name, Count = allProjects.Count(p => p.CategoryId == c.Id) })
                    .ToList();
                rptCategories.DataBind();
            }

            ltlCount.Text = allProjects.Count.ToString("00");
            ltlAllCount.Text = allProjects.Count.ToString("00");

            rptProjects.DataSource = projects;
            rptProjects.DataBind();
            pnlEmpty.Visible = projects.Count == 0;
        }
    }
}
