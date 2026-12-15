using System;
using System.Collections.Generic;
using System.Linq;
using YagizGulsen.Business.Abstract;
using YagizGulsen.Business.Concrete;
using YagizGulsen.DTO.Concrete;
using YagizGulsen.UI.Common;

namespace YagizGulsen.UI.Admin
{
    // AdminBasePage'den miras aldığı için giriş kontrolü otomatik yapılır
    public partial class Dashboard : AdminBasePage
    {
        protected int UnreadCount { get; private set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            ltlUserName.Text = Convert.ToString(Session["AdminUser"]);

            using (IProjectService projectService = new ProjectManager())
            {
                ltlProjectCount.Text = projectService.GetAll().Count.ToString("00");
            }

            using (ICategoryService categoryService = new CategoryManager())
            {
                ltlCategoryCount.Text = categoryService.GetAll().Count.ToString("00");
            }

            using (ISkillService skillService = new SkillManager())
            {
                ltlSkillCount.Text = skillService.GetAll().Count.ToString("00");
            }

            using (IMessageService messageService = new MessageManager())
            {
                UnreadCount = messageService.GetUnreadCount();
                ltlUnreadCount.Text = UnreadCount.ToString("00");

                List<MessageDto> lastMessages = messageService.GetAll().Take(5).ToList();
                rptLastMessages.DataSource = lastMessages;
                rptLastMessages.DataBind();
                pnlNoMessage.Visible = lastMessages.Count == 0;
            }
        }
    }
}
