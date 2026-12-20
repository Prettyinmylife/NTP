<%@ Page Title="Kategoriler" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="Categories.aspx.cs" Inherits="YagizGulsen.UI.Admin.Categories" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="page-head">
        <div>
            <h1 class="page-title">Kategoriler</h1>
            <p class="page-desc">Projeleri gruplamak için kullanılır; Projeler sayfasındaki filtrede görünür. İçinde proje olan kategori silinemez.</p>
        </div>
    </div>

    <div class="split">
        <!-- Ekle / Güncelle formu -->
        <section class="panel">
            <div class="panel-head">
                <h2><asp:Literal ID="ltlFormTitle" runat="server" Text="Yeni kategori" /></h2>
                <span class="eyebrow">Form</span>
            </div>
            <div class="panel-body">
                <asp:HiddenField ID="hfId" runat="server" Value="0" />
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="txtName">Kategori adı</asp:Label>
                    <asp:TextBox ID="txtName" runat="server" CssClass="input" MaxLength="50" placeholder="Örn: Web" />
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
                <h2>Tüm kategoriler</h2>
                <span class="eyebrow">Category tablosu</span>
            </div>
            <table class="table">
                <thead>
                    <tr><th>#</th><th>Ad</th><th><span class="sr">İşlemler</span></th></tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptCategories" runat="server" OnItemCommand="rptCategories_ItemCommand">
                        <ItemTemplate>
                            <tr>
                                <td class="id"><%#: Eval("Id") %></td>
                                <td class="title"><%#: Eval("Name") %></td>
                                <td class="row-actions">
                                    <asp:LinkButton runat="server" CommandName="Duzenle" CommandArgument='<%# Eval("Id") %>' Text="Düzenle" />
                                    <asp:LinkButton runat="server" CommandName="Sil" CommandArgument='<%# Eval("Id") %>' Text="Sil" CssClass="danger"
                                        OnClientClick="return confirm('Bu kategori silinsin mi?');" />
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </section>
    </div>

</asp:Content>
