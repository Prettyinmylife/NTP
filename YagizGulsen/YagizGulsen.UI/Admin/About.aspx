<%@ Page Title="Hakkımda" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="YagizGulsen.UI.Admin.About" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="page-head">
        <div>
            <h1 class="page-title">Hakkımda</h1>
            <p class="page-desc">Anasayfanın en üstündeki bilgiler. Buradaki değişiklikler sitede hemen görünür.</p>
        </div>
        <a class="btn btn-ghost" href="../Default.aspx" target="_blank">Anasayfada gör &#8599;</a>
    </div>

    <section class="panel">
        <div class="panel-head">
            <h2>Profil bilgileri</h2>
            <span class="eyebrow">About tablosu</span>
        </div>
        <div class="panel-body">
            <div class="form-grid">
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="txtFullName">Ad soyad</asp:Label>
                    <asp:TextBox ID="txtFullName" runat="server" CssClass="input" MaxLength="100" />
                </div>
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="txtTitle">Ünvan</asp:Label>
                    <asp:TextBox ID="txtTitle" runat="server" CssClass="input" MaxLength="100" placeholder="Örn: Yazılım Geliştirici" />
                </div>
                <div class="field full">
                    <asp:Label runat="server" AssociatedControlID="txtDescription">Açıklama</asp:Label>
                    <asp:TextBox ID="txtDescription" runat="server" CssClass="input" TextMode="MultiLine" Rows="5" />
                    <p class="hint">Anasayfada ünvanın altında görünür. 2-3 cümle yeterli.</p>
                </div>
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="txtEmail">E-posta</asp:Label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="input" MaxLength="100" />
                </div>
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="txtGithubUrl">GitHub adresi</asp:Label>
                    <asp:TextBox ID="txtGithubUrl" runat="server" CssClass="input" MaxLength="300" placeholder="https://github.com/kullaniciadi" />
                </div>
                <div class="field full">
                    <asp:Label runat="server" AssociatedControlID="txtImageUrl">Fotoğraf adresi <span class="muted">(isteğe bağlı)</span></asp:Label>
                    <asp:TextBox ID="txtImageUrl" runat="server" CssClass="input" MaxLength="300" placeholder="Content/images/yagiz-gulsen.jpg" />
                    <p class="hint">Anasayfada isminin üstünde çerçeveli olarak görünür. Dosyayı Content/images klasörüne koyup yolunu yaz ya da https:// ile başlayan bir adres ver.</p>
                </div>
            </div>
        </div>
        <div class="form-actions">
            <asp:Button ID="btnSave" runat="server" Text="Değişiklikleri kaydet" CssClass="btn" OnClick="btnSave_Click" />
        </div>
    </section>

</asp:Content>
