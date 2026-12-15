using System;
using System.Collections.Generic;
using System.Web.UI.WebControls;
using YagizGulsen.Business.Abstract;
using YagizGulsen.Business.Concrete;
using YagizGulsen.DTO.Concrete;
using YagizGulsen.UI.Common;

namespace YagizGulsen.UI.Admin
{
    public partial class Messages : AdminBasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadMessages();
            }
        }

        private void LoadMessages()
        {
            using (IMessageService messageService = new MessageManager())
            {
                List<MessageDto> messages = messageService.GetAll();
                rptMessages.DataSource = messages;
                rptMessages.DataBind();
                pnlEmpty.Visible = messages.Count == 0;
            }
        }

        protected void rptMessages_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int id = ToInt(Convert.ToString(e.CommandArgument));

            using (IMessageService messageService = new MessageManager())
            {
                if (e.CommandName == "Okundu")
                {
                    messageService.MarkAsRead(id);
                    ShowSuccess("Mesaj okundu olarak işaretlendi.");
                }
                else if (e.CommandName == "Sil")
                {
                    messageService.Delete(id);
                    ShowSuccess("Mesaj silindi.");
                }
            }

            LoadMessages();
        }
    }
}
