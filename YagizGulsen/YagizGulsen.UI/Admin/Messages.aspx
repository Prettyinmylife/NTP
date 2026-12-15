<%@ Page Title="Mesajlar" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="Messages.aspx.cs" Inherits="YagizGulsen.UI.Admin.Messages" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="page-head">
        <div>
            <h1 class="page-title">Mesajlar</h1>
            <p class="page-desc">İletişim formundan gelenler. Turuncu nokta okunmamış mesajı gösterir.</p>
        </div>
    </div>

    <section class="panel">
        <div class="panel-head">
            <h2>Gelen kutusu</h2>
            <span class="eyebrow">Message tablosu</span>
        </div>

        <asp:Repeater ID="rptMessages" runat="server" OnItemCommand="rptMessages_ItemCommand">
            <ItemTemplate>
                <article class="msg <%# (bool)Eval("IsRead") ? "" : "unread" %>">
                    <span class="state"></span>
                    <div>
                        <div class="subject"><%#: Eval("Subject") %></div>
                        <div class="meta">
                            <%#: Eval("FullName") %> &middot;
                            <a href='mailto:<%#: Eval("Email") %>'><%#: Eval("Email") %></a> &middot;
                            <%#: Eval("CreatedDate", "{0:dd.MM.yyyy HH:mm}") %>
                        </div>
                        <p class="body"><%#: Eval("Content") %></p>
                    </div>
                    <div class="row-actions">
                        <asp:LinkButton runat="server" CommandName="Okundu" CommandArgument='<%# Eval("Id") %>' Text="Okundu işaretle"
                            Visible='<%# !(bool)Eval("IsRead") %>' />
                        <asp:LinkButton runat="server" CommandName="Sil" CommandArgument='<%# Eval("Id") %>' Text="Sil" CssClass="danger"
                            OnClientClick="return confirm('Bu mesaj silinsin mi?');" />
                    </div>
                </article>
            </ItemTemplate>
        </asp:Repeater>

        <asp:Panel ID="pnlEmpty" runat="server" CssClass="empty" Visible="false"><em>Gelen kutusu boş.</em>Yeni mesajlar burada görünecek.</asp:Panel>
    </section>

</asp:Content>
