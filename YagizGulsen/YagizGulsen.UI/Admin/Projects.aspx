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
                    <label>Başlık</label>
                    <asp:TextBox ID="txtTitle" runat="server" CssClass="input" />
                </div>
                <div class="field">
                    <label>Kategori</label>
                    <asp:DropDownList ID="ddlCategory" runat="server" CssClass="input" />
                </div>
                <div class="field">
                    <label>Açıklama</label>
                    <asp:TextBox ID="txtDescription" runat="server" CssClass="input" TextMode="MultiLine" Rows="4" />
                </div>
                <div class="field">
                    <label>Proje linki <span class="muted">(isteğe bağlı)</span></label>
                    <asp:TextBox ID="txtProjectUrl" runat="server" CssClass="input" placeholder="https://github.com/..." />
                </div>
                <div class="field">
                    <label>Görsel adresi <span class="muted">(isteğe bağlı)</span></label>
                    <asp:TextBox ID="txtImageUrl" runat="server" CssClass="input" placeholder="https://..." />
                    <p class="hint">Sitede proje satırının üzerine gelince önizleme olarak çıkar.</p>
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
                    <tr><th>#</th><th>Proje</th><th>Kategori</th><th></th></tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptProjects" runat="server" OnItemCommand="rptProjects_ItemCommand">
                        <ItemTemplate>
                            <tr>
                                <td class="id"><%#: ((int)Eval("Id")).ToString("00") %></td>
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
