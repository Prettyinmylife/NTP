<%@ Page Title="Anasayfa" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="YagizGulsen.UI._Default" %>
<%@ Import Namespace="YagizGulsen.UI.Common" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <!-- ============ GİRİŞ (About tablosu) ============ -->
    <section class="hero container">
        <div class="hero-copy">
            <p class="eyebrow"><span class="status-dot"></span><asp:Literal ID="ltlEyebrow" runat="server" Mode="Encode" /></p>
            <h1>Merhaba,<br />ben <em><asp:Literal ID="ltlFirstName" runat="server" Mode="Encode" />.</em></h1>
            <p class="lead"><asp:Literal ID="ltlDescription" runat="server" Mode="Encode" /></p>

            <div class="hero-actions">
                <a class="btn btn-dark" href="Projects.aspx">Projelerimi keşfet <span aria-hidden="true">&#8599;</span></a>
                <a class="text-link" href="Contact.aspx">Birlikte çalışalım <span aria-hidden="true">&rarr;</span></a>
            </div>

            <!-- Sayılar veritabanındaki kayıtlardan sayılır -->
            <div class="hero-meta">
                <div><strong><asp:Literal ID="ltlProjectTotal" runat="server" /></strong><span>Proje</span></div>
                <div><strong><asp:Literal ID="ltlSkillTotal" runat="server" /></strong><span>Teknoloji</span></div>
                <div><strong><asp:Literal ID="ltlCategoryTotal" runat="server" /></strong><span>Kategori</span></div>
            </div>
        </div>

        <div class="hero-visual">
            <div class="visual-orbit"></div>
            <div class="visual-orbit orbit-two"></div>
            <div class="portrait-card">
                <div class="portrait-art">
                    <!-- Fotoğraf varsa fotoğraf, yoksa baş harfler -->
                    <asp:Literal ID="ltlPhoto" runat="server" />
                    <span class="portrait-caption"><asp:Literal ID="ltlCaption" runat="server" /></span>
                </div>
            </div>
            <div class="floating-note note-top">&#10022; Kod + Tasarım</div>
            <div class="floating-note note-bottom">Yeni projelere açık <span class="status-dot"></span></div>
        </div>
    </section>

    <!-- ============ KAYAN BANT (Skill tablosu) ============ -->
    <section class="ticker" aria-label="Kullandığım teknolojiler">
        <div class="ticker-track"><asp:Literal ID="ltlTicker" runat="server" /></div>
    </section>

    <!-- ============ SON PROJELER (Project + Category tabloları) ============ -->
    <section class="section container">
        <div class="section-heading">
            <div>
                <p class="eyebrow">01 / SEÇİLİ İŞLER</p>
                <h2>Son projeler<span class="accent">.</span></h2>
            </div>
            <a class="text-link" href="Projects.aspx">Tüm projeler (<asp:Literal ID="ltlProjectCount" runat="server" />) <span aria-hidden="true">&#8599;</span></a>
        </div>

        <div class="project-grid">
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
    </section>

    <!-- ============ İLETİŞİM BANDI ============ -->
    <section class="contact-band">
        <div class="container contact-band-inner">
            <div>
                <p class="eyebrow">YENİ BİR FİKRİN Mİ VAR?</p>
                <h2>Birlikte güzel<br />şeyler yapalım.</h2>
            </div>
            <a class="btn btn-light" href="Contact.aspx">İletişime geç <span aria-hidden="true">&#8599;</span></a>
        </div>
    </section>

</asp:Content>
