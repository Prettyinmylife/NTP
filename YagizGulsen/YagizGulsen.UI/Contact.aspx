<%@ Page Title="İletişim" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="YagizGulsen.UI.Contact" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="page-hero container">
        <p class="eyebrow">04 / İLETİŞİM</p>
        <h1>Bir sonraki iyi<br /><em>fikir seninki</em> olsun.</h1>
        <p class="lead">Yeni bir proje, iş birliği veya sadece merhaba demek için bana ulaş.</p>
    </section>

    <section class="container section flush-top contact-layout">

        <!-- İletişim bilgileri (About tablosu) -->
        <div class="contact-details">
            <p class="eyebrow">İLETİŞİM BİLGİLERİ</p>
            <h2>Konuşalım.</h2>
            <asp:HyperLink ID="lnkEmail" runat="server" CssClass="contact-email" />
            <asp:Panel ID="pnlGithub" runat="server" CssClass="detail-item">
                <span>GITHUB</span>
                <b><asp:HyperLink ID="lnkGithub" runat="server" Target="_blank" rel="noopener" /></b>
            </asp:Panel>
            <div class="detail-item">
                <span>MESAJLAR</span>
                <b>Formdan yazdığın mesaj doğrudan bana ulaşır.</b>
            </div>
            <div class="availability"><span class="status-dot"></span> Yeni projelere açık</div>
        </div>

        <!-- İletişim formu: Message tablosuna kaydedilir.
             ValidateRequestMode="Disabled": metinde < işareti varsa ASP.NET hata sayfası açmasın,
             kontrolü iş katmanındaki MessageValidator yapsın ve düzgün bir uyarı göstersin. -->
        <div class="contact-form">
            <asp:Literal ID="ltlAlert" runat="server" EnableViewState="false" />

            <label for="<%= txtFullName.ClientID %>">Adın soyadın
                <asp:TextBox ID="txtFullName" runat="server" placeholder="Adını yaz..." autocomplete="name" MaxLength="100" ValidateRequestMode="Disabled" />
            </label>
            <label for="<%= txtEmail.ClientID %>">E-posta adresin
                <asp:TextBox ID="txtEmail" runat="server" placeholder="ornek@mail.com" autocomplete="email" inputmode="email" MaxLength="100" ValidateRequestMode="Disabled" />
            </label>
            <label for="<%= txtSubject.ClientID %>">Konu
                <asp:TextBox ID="txtSubject" runat="server" placeholder="Ne hakkında?" MaxLength="150" ValidateRequestMode="Disabled" />
            </label>
            <label for="<%= txtContent.ClientID %>">Projen hakkında
                <asp:TextBox ID="txtContent" runat="server" TextMode="MultiLine" Rows="5" placeholder="Bana biraz projenin detaylarından bahset..." maxlength="2000" ValidateRequestMode="Disabled" />
            </label>

            <asp:Button ID="btnSend" runat="server" Text="Mesajı gönder ↗" CssClass="btn btn-dark" OnClick="btnSend_Click" />
            <p class="form-note">Tüm alanlar zorunlu. Bilgilerin yalnız sana geri dönmek için kullanılır.</p>
        </div>

    </section>

</asp:Content>
