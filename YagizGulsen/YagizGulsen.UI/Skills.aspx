<%@ Page Title="Yetenekler" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Skills.aspx.cs" Inherits="YagizGulsen.UI.Skills" %>
<%@ Import Namespace="YagizGulsen.UI.Common" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="page-hero container">
        <p class="eyebrow">03 / YETENEKLER</p>
        <h1>Doğru araçlar,<br /><em>anlamlı işler.</em></h1>
        <p class="lead">Nesne tabanlı programlamayı, veritabanını ve web arayüzünü aynı projede bir araya getiriyorum.</p>
    </section>

    <!-- ============ YETENEKLER (Skill tablosu) ============ -->
    <section class="container section skills-layout">
        <div class="skill-intro">
            <p class="eyebrow">NASIL ÇALIŞIYORUM?</p>
            <h2>Fikirleri sonuca<br />taşıyan yaklaşım.</h2>
            <p>Önce problemi anlıyor, sonra katmanlara ayrılmış, okunur ve kolay geliştirilebilir bir çözüm kuruyorum.</p>
        </div>

        <div class="skill-list">
            <asp:Repeater ID="rptSkills" runat="server">
                <ItemTemplate>
                    <div class="skill-row">
                        <div><span><%# UiHelper.TwoDigits(Container.ItemIndex + 1) %></span><h3><%#: Eval("Name") %></h3></div>
                        <p><span class="bar" aria-hidden="true"><i style="width: <%# Eval("Level") %>%"></i></span><%# UiHelper.LevelName((int)Eval("Level")) %></p>
                        <b><%# Eval("Level") %>%</b>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </section>

    <!-- ============ ARAÇLAR ============ -->
    <section class="soft-section">
        <div class="container section">
            <p class="eyebrow">ARAÇ KUTUM</p>
            <h2>Kullandığım araçlar<span class="accent">.</span></h2>
            <div class="tool-cloud">
                <span>Visual Studio</span><span>SQL Server</span><span>Entity Framework 6</span><span>FluentValidation</span>
                <span>IIS Express</span><span>Git</span><span>GitHub</span>
            </div>
        </div>
    </section>

</asp:Content>
