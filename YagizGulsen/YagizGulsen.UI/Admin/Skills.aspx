<%@ Page Title="Yetenekler" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="Skills.aspx.cs" Inherits="YagizGulsen.UI.Admin.Skills" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="page-head">
        <div>
            <h1 class="page-title">Yetenekler</h1>
            <p class="page-desc">Anasayfadaki "Araç kutusu" listesi. Seviyesi en yüksek olan en üstte görünür.</p>
        </div>
    </div>

    <div class="split">
        <!-- Ekle / Güncelle formu -->
        <section class="panel">
            <div class="panel-head">
                <h2><asp:Literal ID="ltlFormTitle" runat="server" Text="Yeni yetenek" /></h2>
                <span class="eyebrow">Form</span>
            </div>
            <div class="panel-body form-stack">
                <asp:HiddenField ID="hfId" runat="server" Value="0" />
                <div class="field">
                    <label>Yetenek adı</label>
                    <asp:TextBox ID="txtName" runat="server" CssClass="input" placeholder="Örn: C#" />
                </div>
                <div class="field">
                    <label>Seviye</label>
                    <asp:TextBox ID="txtLevel" runat="server" CssClass="input" placeholder="0 ile 100 arası, örn: 80" />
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
                <h2>Tüm yetenekler</h2>
                <span class="eyebrow">Skill tablosu</span>
            </div>
            <table class="table">
                <thead>
                    <tr><th>#</th><th>Yetenek</th><th>Seviye</th><th></th></tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptSkills" runat="server" OnItemCommand="rptSkills_ItemCommand">
                        <ItemTemplate>
                            <tr>
                                <td class="id"><%#: ((int)Eval("Id")).ToString("00") %></td>
                                <td class="title"><%#: Eval("Name") %></td>
                                <td>
                                    <span class="meter"><i style="width:<%#: Eval("Level") %>%"></i></span>
                                    <span class="level"><%#: Eval("Level") %></span>
                                </td>
                                <td class="row-actions">
                                    <asp:LinkButton runat="server" CommandName="Duzenle" CommandArgument='<%# Eval("Id") %>' Text="Düzenle" />
                                    <asp:LinkButton runat="server" CommandName="Sil" CommandArgument='<%# Eval("Id") %>' Text="Sil" CssClass="danger"
                                        OnClientClick="return confirm('Bu yetenek silinsin mi?');" />
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </section>
    </div>

</asp:Content>
