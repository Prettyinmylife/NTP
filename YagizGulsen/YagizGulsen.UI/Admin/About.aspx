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
                    <label>Ad soyad</label>
                    <asp:TextBox ID="txtFullName" runat="server" CssClass="input" />
                </div>
                <div class="field">
                    <label>Ünvan</label>
                    <asp:TextBox ID="txtTitle" runat="server" CssClass="input" placeholder="Örn: Yazılım Geliştirici" />
                </div>
                <div class="field full">
                    <label>Açıklama</label>
                    <asp:TextBox ID="txtDescription" runat="server" CssClass="input" TextMode="MultiLine" Rows="5" />
                    <p class="hint">Anasayfada büyük puntoyla gösterilir. Kısa ve net tutmak iyi olur.</p>
                </div>
                <div class="field">
                    <label>E-posta</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="input" />
                </div>
                <div class="field">
                    <label>GitHub adresi</label>
                    <asp:TextBox ID="txtGithubUrl" runat="server" CssClass="input" placeholder="https://github.com/kullaniciadi" />
                </div>
                <div class="field full">
                    <label>Fotoğraf adresi <span class="muted">(isteğe bağlı)</span></label>
                    <asp:TextBox ID="txtImageUrl" runat="server" CssClass="input" placeholder="https://..." />
                    <p class="hint">Eklersen anasayfada isminin yanında siyah-beyaz bir portre olarak görünür.</p>
                </div>
            </div>
        </div>
        <div class="form-actions">
            <asp:Button ID="btnSave" runat="server" Text="Değişiklikleri kaydet" CssClass="btn" OnClick="btnSave_Click" />
        </div>
    </section>

</asp:Content>
