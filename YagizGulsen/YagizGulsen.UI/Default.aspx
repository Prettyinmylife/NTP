<%@ Page Title="Anasayfa" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="YagizGulsen.UI._Default" %>
<%@ Import Namespace="YagizGulsen.UI.Common" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <!-- ============ HAKKIMDA (About tablosu) ============ -->
    <section class="hero <%= HeroCss %>">
        <div class="wrap">
            <div class="hero-top">
                <span class="eyebrow">Kişisel portfolyo &mdash; <%: DateTime.Now.Year %></span>
                <span class="eyebrow"><i class="dot"></i><asp:Literal ID="ltlTitleTop" runat="server" Mode="Encode" /></span>
            </div>

            <div class="hero-grid">
                <h1 class="hero-name"><asp:Literal ID="ltlHeroName" runat="server" /></h1>

                <aside class="hero-aside">
                    <asp:Literal ID="ltlPhoto" runat="server" />
                    <div class="facts">
                        <div class="fact">
                            <span class="eyebrow">Ünvan</span>
                            <strong><asp:Literal ID="ltlTitle" runat="server" Mode="Encode" /></strong>
                        </div>
                        <div class="fact">
                            <span class="eyebrow">E-posta</span>
                            <asp:HyperLink ID="lnkEmail" runat="server" />
                        </div>
                        <div class="fact">
                            <span class="eyebrow">GitHub</span>
                            <asp:HyperLink ID="lnkGithub" runat="server" Target="_blank" rel="noopener" />
                        </div>
                        <div class="fact">
                            <span class="eyebrow">Arşiv</span>
                            <strong><asp:Literal ID="ltlProjectCount" runat="server" /> proje</strong>
                        </div>
                    </div>
                </aside>
            </div>

            <div class="hero-intro reveal">
                <span class="eyebrow">(Hakkımda)</span>
                <p class="hero-lead"><asp:Literal ID="ltlDescription" runat="server" Mode="Encode" /></p>
                <div class="hero-actions">
                    <a class="btn" href="Projects.aspx">Projeleri incele <span class="arrow">&rarr;</span></a>
                    <a class="btn btn-ghost" href="Contact.aspx">İletişime geç</a>
                </div>
            </div>
        </div>
    </section>

    <!-- ============ YETENEKLER (Skill tablosu) ============ -->
    <section class="section">
        <div class="wrap">
            <div class="section-head reveal">
                <span class="eyebrow">(02) Yetenekler</span>
                <h2 class="section-title">Araç <em>kutusu</em></h2>
                <span class="aside eyebrow">Seviye / 100</span>
            </div>
            <div class="section-body">
                <div class="skills">
                    <asp:Repeater ID="rptSkills" runat="server">
                        <ItemTemplate>
                            <div class="skill reveal" style="--w:<%#: Eval("Level") %>%">
                                <span class="idx"><%# (Container.ItemIndex + 1).ToString("00") %></span>
                                <span class="name"><%#: Eval("Name") %></span>
                                <span class="meter"><i></i></span>
                                <span class="val"><%#: Eval("Level") %></span>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>
        </div>
    </section>

    <!-- ============ SON PROJELER (Project + Category tabloları) ============ -->
    <section class="section">
        <div class="wrap">
            <div class="section-head reveal">
                <span class="eyebrow">(03) Seçili işler</span>
                <h2 class="section-title">Son <em>projeler</em></h2>
                <a class="aside text-link" href="Projects.aspx">Tüm projeler (<asp:Literal ID="ltlAllProjects" runat="server" />) &#8599;</a>
            </div>
            <div class="works">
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
        </div>
    </section>

</asp:Content>
