using System;
using System.Web.UI;
using YagizGulsen.Business.Abstract;
using YagizGulsen.Business.Concrete;

namespace YagizGulsen.UI.Admin
{
    // Admin sayfalarının ortak şablonu (sol menü + üst bar)
    public partial class AdminMaster : MasterPage
    {
        // Üst bardaki "Yönetim / Projeler" yazısı için sayfanın adı
        protected string PageName { get; private set; }

        // PreRender: sayfadaki butonlar çalıştıktan SONRA çalışır,
        // böylece okunmamış mesaj sayısı her zaman güncel görünür.
        protected void Page_PreRender(object sender, EventArgs e)
        {
            PageName = Page.Title;
            Page.Title = Page.Title + " — Yönetim";
            ltlUser.Text = Convert.ToString(Session["AdminUser"]);

            using (IAboutService aboutService = new AboutManager())
            {
                string name = aboutService.Get().FullName;
                ltlBrand.Text = string.IsNullOrWhiteSpace(name) ? "Portfolyo" : name;
            }

            using (IMessageService messageService = new MessageManager())
            {
                int unread = messageService.GetUnreadCount();
                ltlUnread.Text = unread > 0 ? "<span class=\"count\">" + unread + "</span>" : "";
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Admin/Login.aspx");
        }
    }
}
