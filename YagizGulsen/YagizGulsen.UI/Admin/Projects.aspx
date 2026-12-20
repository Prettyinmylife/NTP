<%@ Page Title="Projeler" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="Projects.aspx.cs" Inherits="YagizGulsen.UI.Admin.Projects" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="page-head">
        <div>
            <h1 class="page-title">Projeler</h1>
            <p class="page-desc">Sitedeki iş listesi. En son eklenen proje anasayfada en üstte görünür.</p>
        </div>
        <a class="btn btn-ghost" href="../Projects.aspx" target="_blank">Sitede gör &#8599;</a>
    </div>

    <div class="split">
        <!-- Ekle / Güncelle formu -->
        <section class="panel">
            <div class="panel-head">
                <h2><asp:Literal ID="ltlFormTitle" runat="server" Text="Yeni proje" /></h2>
                <span class="eyebrow">Form</span>
            </div>
            <div class="panel-body form-stack">
                <asp:HiddenField ID="hfId" runat="server" Value="0" />
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="txtTitle">Başlık</asp:Label>
                    <asp:TextBox ID="txtTitle" runat="server" CssClass="input" MaxLength="100" />
                </div>
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="ddlCategory">Kategori</asp:Label>
                    <asp:DropDownList ID="ddlCategory" runat="server" CssClass="input" />
                </div>
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="txtDescription">Açıklama</asp:Label>
                    <asp:TextBox ID="txtDescription" runat="server" CssClass="input" TextMode="MultiLine" Rows="4" />
                </div>
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="txtProjectUrl">Proje linki <span class="muted">(isteğe bağlı)</span></asp:Label>
                    <asp:TextBox ID="txtProjectUrl" runat="server" CssClass="input" MaxLength="300" placeholder="https://github.com/..." />
                </div>
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="txtImageUrl">Görsel adresi <span class="muted">(isteğe bağlı)</span></asp:Label>
                    <asp:TextBox ID="txtImageUrl" runat="server" CssClass="input" MaxLength="300" placeholder="https://..." />
                    <p class="hint">Projenin kapağında görünür. Boş bırakılırsa kapakta projenin baş harfi olur.</p>
                </div>
            </div>
            <div class="form-actions">
                <asp:Button ID="btnSave" runat="server" Text="Kaydet" CssClass="btn" OnClick="btnSave_Click" />
                <asp:Button ID="btnCancel" runat="server" Text="Vazgeç" CssClass="btn btn-ghost" OnClick="btnCancel_Click" />
            </div>
        </section>

        <!-- Liste -->
        <section class="panel">
            <div class="panel-head">
                <h2>Tüm projeler</h2>
                <span class="eyebrow">Project tablosu</span>
            </div>
            <table class="table">
                <thead>
                    <tr><th>#</th><th>Proje</th><th>Kategori</th><th><span class="sr">İşlemler</span></th></tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptProjects" runat="server" OnItemCommand="rptProjects_ItemCommand">
                        <ItemTemplate>
                            <tr>
                                <td class="id"><%#: Eval("Id") %></td>
                                <td>
                                    <div class="title"><%#: Eval("Title") %></div>
                                    <div class="sub"><%#: string.IsNullOrEmpty((string)Eval("ProjectUrl")) ? "Link yok" : Eval("ProjectUrl") %></div>
                                </td>
                                <td><span class="tag"><%#: Eval("CategoryName") %></span></td>
                                <td class="row-actions">
                                    <asp:LinkButton runat="server" CommandName="Duzenle" CommandArgument='<%# Eval("Id") %>' Text="Düzenle" />
                                    <asp:LinkButton runat="server" CommandName="Sil" CommandArgument='<%# Eval("Id") %>' Text="Sil" CssClass="danger"
                                        OnClientClick="return confirm('Bu proje silinsin mi?');" />
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </section>
    </div>

</asp:Content>
