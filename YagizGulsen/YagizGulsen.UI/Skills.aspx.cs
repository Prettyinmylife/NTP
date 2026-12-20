using System;
using System.Web.UI;
using YagizGulsen.Business.Abstract;
using YagizGulsen.Business.Concrete;

namespace YagizGulsen.UI
{
    // Yetenekler sayfası: Skill tablosundaki kayıtlar, seviyesi yüksek olan önce (sıralamayı iş katmanı yapar)
    public partial class Skills : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack)
            {
                return;
            }

            using (ISkillService skillService = new SkillManager())
            {
                rptSkills.DataSource = skillService.GetAll();
                rptSkills.DataBind();
            }
        }
    }
}
