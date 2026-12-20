<%@ Page Title="Projeler" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Projects.aspx.cs" Inherits="YagizGulsen.UI.Projects" %>
<%@ Import Namespace="YagizGulsen.UI.Common" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="page-hero container">
        <p class="eyebrow">02 / PORTFOLYO</p>
        <h1>Seçilmiş işler,<br /><em>gerçek çözümler.</em></h1>
        <p class="lead">Fikirden son dokunuşa kadar geliştirdiğim projeler. Kategoriye göre süzebilirsin.</p>
    </section>

    <section class="container section flush-top">

        <!-- Kategori filtresi (Category tablosu) -->
        <div class="filter-row">
            <span>TOPLAM <asp:Literal ID="ltlShownCount" runat="server" /> PROJE</span>
            <nav class="filters" aria-label="Kategoriler">
                <a href="Projects.aspx" class="<%= SelectedCategoryId == 0 ? "filter-btn active" : "filter-btn" %>">Tümü <small><asp:Literal ID="ltlAllCount" runat="server" /></small></a>
                <asp:Repeater ID="rptCategories" runat="server">
                    <ItemTemplate>
                        <a href="Projects.aspx?kategori=<%# Eval("Id") %>"
                           class="<%# (int)Eval("Id") == SelectedCategoryId ? "filter-btn active" : "filter-btn" %>"><%#: Eval("Name") %> <small><%# Eval("Count") %></small></a>
                    </ItemTemplate>
                </asp:Repeater>
            </nav>
        </div>

        <!-- Projeler (Project tablosu) -->
        <div class="project-grid portfolio-grid">
            <asp:Repeater ID="rptProjects" runat="server">
                <ItemTemplate>
                    <article class="project-card">
                        <%# UiHelper.ProjectArt(Container.ItemIndex + 1, Eval("Id"), Eval("Title"), Eval("ImageUrl"), Eval("CategoryName")) %>
                        <div class="project-info">
                            <div>
                                <h3><%#: Eval("Title") %></h3>
                                <p class="meta"><%#: Eval("CategoryName") %></p>
                                <p class="desc"><%#: Eval("Description") %></p>
                            </div>
                            <%# UiHelper.ProjectLink(Eval("ProjectUrl"), Eval("Title")) %>
                        </div>
                    </article>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <asp:Panel ID="pnlEmpty" runat="server" CssClass="empty" Visible="false">
            <strong>Henüz boş</strong>
            Bu kategoride henüz proje yok.
        </asp:Panel>
    </section>

</asp:Content>
