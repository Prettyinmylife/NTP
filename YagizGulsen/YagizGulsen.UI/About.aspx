<%@ Page Title="Hakkımda" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="YagizGulsen.UI.About" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="page-hero container">
        <p class="eyebrow">01 / HAKKIMDA</p>
        <h1>İyi işler, iyi<br /><em>hikâyelerden</em> doğar.</h1>
        <p class="lead">Kodun yalnızca çalışması değil, anlaşılır olması ve bir amaca hizmet etmesi gerektiğine inanıyorum.</p>
    </section>

    <!-- ============ KISACA BEN (About tablosu) ============ -->
    <section class="about-layout container section">
        <div class="about-portrait">
            <div class="portrait-art">
                <asp:Literal ID="ltlPhoto" runat="server" />
                <span class="portrait-caption"><asp:Literal ID="ltlCaption" runat="server" /></span>
            </div>
            <p class="image-note">Meraklı zihin, üretken eller. &#10035;</p>
        </div>

        <div class="about-copy">
            <p class="eyebrow">KISACA BEN</p>
            <h2>Selam, ben <asp:Literal ID="ltlFirstName" runat="server" Mode="Encode" />.</h2>
            <p><asp:Literal ID="ltlDescription" runat="server" Mode="Encode" /></p>
            <p>Çalışma sürecimde araştırmayı, doğru soruları sormayı ve detaylara özen göstermeyi önemsiyorum. Çünkü güçlü bir sonuç, güçlü bir düşünce süreciyle ortaya çıkar.</p>
            <blockquote>“Basitlik, karmaşıklığın içinden süzülen berraklıktır.”</blockquote>
            <a class="btn btn-dark" href="Contact.aspx">Bir merhaba de <span aria-hidden="true">&#8599;</span></a>
        </div>
    </section>

    <!-- ============ YOLCULUĞUM ============ -->
    <section class="soft-section">
        <div class="container section">
            <p class="eyebrow">YOLCULUĞUM</p>
            <h2>Eğitim &amp; projeler<span class="accent">.</span></h2>
            <div class="timeline">
                <div class="timeline-item">
                    <span>ŞİMDİ</span>
                    <div>
                        <h3>Bilgisayar Programcılığı · Son sınıf</h3>
                        <p>Manisa Celal Bayar Üniversitesi, Manisa Teknik Bilimler MYO, Bilgisayar Teknolojisi Bölümü.</p>
                    </div>
                </div>
                <div class="timeline-item">
                    <span>2026 — 2027 GÜZ</span>
                    <div>
                        <h3>Nesne Tabanlı Programlama · Dönem projesi</h3>
                        <p>Bu portfolyo sitesi: katmanlı mimari, Entity Framework 6, MSSQL ve yönetim paneli.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

</asp:Content>
