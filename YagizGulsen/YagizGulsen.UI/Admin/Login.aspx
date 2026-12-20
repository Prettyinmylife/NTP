<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="YagizGulsen.UI.Admin.Login" %>

<!DOCTYPE html>
<html lang="tr">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Giriş — Yönetim</title>
    <link rel="icon" type="image/svg+xml" href="~/Content/favicon.svg" />
    <link href="~/Content/fonts/fonts.css?v=7" rel="stylesheet" />
    <link href="~/Content/admin.css?v=7" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="login">

            <section class="login-art">
                <a class="eyebrow" href="../Default.aspx">&larr; Siteye dön</a>
                <p class="big">Yönetim<br />paneli</p>
                <p class="eyebrow">Hakkımda &middot; Projeler &middot; Kategoriler &middot; Yetenekler &middot; Mesajlar</p>
            </section>

            <section class="login-side">
                <div class="login-form">
                    <h1>Tekrar hoş geldin.</h1>
                    <p>Devam etmek için giriş yap.</p>

                    <asp:Literal ID="ltlAlert" runat="server" EnableViewState="false" />

                    <div class="field">
                        <label for="txtUserName">Kullanıcı adı</label>
                        <asp:TextBox ID="txtUserName" runat="server" CssClass="input" MaxLength="50" ClientIDMode="Static" autocomplete="username" />
                    </div>
                    <div class="field">
                        <label for="txtPassword">Şifre</label>
                        <asp:TextBox ID="txtPassword" runat="server" CssClass="input" TextMode="Password" MaxLength="100" ClientIDMode="Static" autocomplete="current-password" />
                    </div>

                    <asp:Button ID="btnLogin" runat="server" Text="Giriş yap" CssClass="btn btn-block" OnClick="btnLogin_Click" />

                    <p class="login-hint eyebrow">Bu alan sadece site sahibi içindir.</p>
                </div>
            </section>

        </div>
    </form>
</body>
</html>
