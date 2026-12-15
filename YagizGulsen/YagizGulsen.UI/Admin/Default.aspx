<%@ Page Title="Panel" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="YagizGulsen.UI.Admin.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="page-head">
        <div>
            <h1 class="page-title">Merhaba, <em><asp:Literal ID="ltlUserName" runat="server" Mode="Encode" /></em>.</h1>
            <p class="page-desc">Sitendeki içeriğin özeti. Bir kutuya tıklayarak ilgili bölümü yönetebilirsin.</p>
        </div>
        <a class="btn btn-ghost" href="../Default.aspx" target="_blank">Siteyi aç &#8599;</a>
    </div>

    <section class="panel">
        <div class="stats">
            <a class="stat" href="Projects.aspx">
                <span class="eyebrow">Projeler</span>
                <span class="num"><asp:Literal ID="ltlProjectCount" runat="server" /></span>
                <span class="more">Projeleri yönet &rarr;</span>
            </a>
            <a class="stat" href="Categories.aspx">
                <span class="eyebrow">Kategoriler</span>
                <span class="num"><asp:Literal ID="ltlCategoryCount" runat="server" /></span>
                <span class="more">Kategorileri yönet &rarr;</span>
            </a>
            <a class="stat" href="Skills.aspx">
                <span class="eyebrow">Yetenekler</span>
                <span class="num"><asp:Literal ID="ltlSkillCount" runat="server" /></span>
                <span class="more">Yetenekleri yönet &rarr;</span>
            </a>
            <a class="stat <%= UnreadCount > 0 ? "hot" : "" %>" href="Messages.aspx">
                <span class="eyebrow">Okunmamış mesaj</span>
                <span class="num"><asp:Literal ID="ltlUnreadCount" runat="server" /></span>
                <span class="more">Mesajları oku &rarr;</span>
            </a>
        </div>
    </section>

    <section class="panel">
        <div class="panel-head">
            <h2>Son mesajlar</h2>
            <a href="Messages.aspx">Tümünü gör &rarr;</a>
        </div>
        <table class="table">
            <thead>
                <tr><th>Gönderen</th><th>Konu</th><th>Tarih</th><th>Durum</th></tr>
            </thead>
            <tbody>
                <asp:Repeater ID="rptLastMessages" runat="server">
                    <ItemTemplate>
                        <tr>
                            <td>
                                <div class="title"><%#: Eval("FullName") %></div>
                                <div class="sub"><%#: Eval("Email") %></div>
                            </td>
                            <td><%#: Eval("Subject") %></td>
                            <td class="mono"><%#: Eval("CreatedDate", "{0:dd.MM.yyyy  HH:mm}") %></td>
                            <td><%# (bool)Eval("IsRead") ? "<span class=\"tag\">Okundu</span>" : "<span class=\"tag tag-new\">Yeni</span>" %></td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
            </tbody>
        </table>
        <asp:Panel ID="pnlNoMessage" runat="server" CssClass="empty" Visible="false"><em>Sessiz.</em>Henüz mesaj gelmedi.</asp:Panel>
    </section>

</asp:Content>
