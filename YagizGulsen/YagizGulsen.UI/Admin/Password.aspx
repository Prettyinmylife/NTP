<%@ Page Title="Şifre değiştir" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="Password.aspx.cs" Inherits="YagizGulsen.UI.Admin.Password" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="page-head">
        <div>
            <h1 class="page-title">Şifre değiştir</h1>
            <p class="page-desc">Yeni şifre en az 8 karakter olmalı, içinde en az bir harf ve bir rakam bulunmalı.</p>
        </div>
    </div>

    <section class="panel">
        <div class="panel-head">
            <h2>Yönetici şifresi</h2>
            <span class="eyebrow">Admin tablosu</span>
        </div>
        <div class="panel-body form-grid">
            <div class="field full">
                <asp:Label runat="server" AssociatedControlID="txtCurrent">Mevcut şifre</asp:Label>
                <asp:TextBox ID="txtCurrent" runat="server" CssClass="input" TextMode="Password" MaxLength="100" autocomplete="current-password" />
            </div>
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="txtNew">Yeni şifre</asp:Label>
                <asp:TextBox ID="txtNew" runat="server" CssClass="input" TextMode="Password" MaxLength="100" autocomplete="new-password" />
            </div>
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="txtRepeat">Yeni şifre (tekrar)</asp:Label>
                <asp:TextBox ID="txtRepeat" runat="server" CssClass="input" TextMode="Password" MaxLength="100" autocomplete="new-password" />
            </div>
        </div>
        <div class="form-actions">
            <asp:Button ID="btnSave" runat="server" Text="Şifreyi değiştir" CssClass="btn" OnClick="btnSave_Click" />
        </div>
    </section>

</asp:Content>
