<%@ Page Title="Projeler" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Projects.aspx.cs" Inherits="YagizGulsen.UI.Projects" %>
<%@ Import Namespace="YagizGulsen.UI.Common" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="page-head">
        <div class="wrap">
            <span class="eyebrow">(Arşiv) &mdash; Tüm işler</span>
            <div class="page-head-grid">
                <h1 class="page-title">Projeler<sup><asp:Literal ID="ltlCount" runat="server" /></sup></h1>
                <p class="page-lead">Geliştirdiğim projelerin tamamı. Kategoriye göre filtreleyebilir, linki olan projeleri inceleyebilirsin.</p>
            </div>
        </div>
    </section>

    <section class="wrap" style="padding-bottom: clamp(72px, 10vw, 150px)">

        <!-- Kategori filtresi (Category tablosu) -->
        <nav class="filters" aria-label="Kategoriler">
            <a href="Projects.aspx" class="<%= SelectedCategoryId == 0 ? "filter active" : "filter" %>">Tümü<sup><asp:Literal ID="ltlAllCount" runat="server" /></sup></a>
            <asp:Repeater ID="rptCategories" runat="server">
                <ItemTemplate>
                    <a href="Projects.aspx?kategori=<%# Eval("Id") %>"
                       class="<%# (int)Eval("Id") == SelectedCategoryId ? "filter active" : "filter" %>"><%#: Eval("Name") %><sup><%# ((int)Eval("Count")).ToString("00") %></sup></a>
                </ItemTemplate>
            </asp:Repeater>
        </nav>

        <!-- Projeler (Project tablosu) -->
        <div class="works flush">
            <asp:Repeater ID="rptProjects" runat="server">
                <ItemTemplate>
                    <article class="work reveal" data-img="<%# UiHelper.ImageAttr(Eval("ImageUrl")) %>">
                        <span class="idx"><%# (Container.ItemIndex + 1).ToString("00") %></span>
                        <div>
                            <h3><%#: Eval("Title") %></h3>
                            <p><%#: Eval("Description") %></p>
                        </div>
                        <span class="cat"><%#: Eval("CategoryName") %></span>
                        <span class="go"><%# UiHelper.ProjectLink(Eval("ProjectUrl")) %></span>
                    </article>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <asp:Panel ID="pnlEmpty" runat="server" CssClass="empty" Visible="false">
            <em>Henüz boş.</em>
            Bu kategoride henüz proje yok.
        </asp:Panel>
    </section>

</asp:Content>
