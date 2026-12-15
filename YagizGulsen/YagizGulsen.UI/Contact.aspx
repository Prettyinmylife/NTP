<%@ Page Title="İletişim" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="YagizGulsen.UI.Contact" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="page-head">
        <div class="wrap">
            <span class="eyebrow">(İletişim)</span>
            <div class="page-head-grid">
                <h1 class="page-title">Bir <em>merhaba</em> yaz.</h1>
                <p class="page-lead">Bir proje fikri, bir soru ya da sadece selam. Formu doldur, mesajın doğrudan bana ulaşsın.</p>
            </div>
        </div>
    </section>

    <section class="wrap">
        <div class="contact">

            <aside class="contact-side reveal">
                <div class="details">
                    <div class="detail">
                        <span class="eyebrow">E-posta</span>
                        <asp:HyperLink ID="lnkEmail" runat="server" />
                    </div>
                    <div class="detail">
                        <span class="eyebrow">GitHub</span>
                        <asp:HyperLink ID="lnkGithub" runat="server" Target="_blank" rel="noopener" />
                    </div>
                    <div class="detail">
                        <span class="eyebrow">Mesajlar</span>
                        <span>Yönetim panelinde okunur</span>
                    </div>
                </div>
                <p class="contact-note">Tüm alanlar zorunludur. Bilgilerin sadece sana geri dönmek için kullanılır.</p>
            </aside>

            <!-- İletişim formu: Message tablosuna kaydedilir -->
            <div class="contact-form reveal">
                <asp:Literal ID="ltlAlert" runat="server" EnableViewState="false" />

                <div class="fields">
                    <div class="field">
                        <span class="n">01</span>
                        <div>
                            <label class="eyebrow" for="<%= txtFullName.ClientID %>">Adın soyadın</label>
                            <asp:TextBox ID="txtFullName" runat="server" placeholder="Ad Soyad" autocomplete="name" />
                        </div>
                    </div>
                    <div class="field">
                        <span class="n">02</span>
                        <div>
                            <label class="eyebrow" for="<%= txtEmail.ClientID %>">E-posta adresin</label>
                            <asp:TextBox ID="txtEmail" runat="server" placeholder="ornek@eposta.com" autocomplete="email" />
                        </div>
                    </div>
                    <div class="field">
                        <span class="n">03</span>
                        <div>
                            <label class="eyebrow" for="<%= txtSubject.ClientID %>">Konu</label>
                            <asp:TextBox ID="txtSubject" runat="server" placeholder="Ne hakkında?" />
                        </div>
                    </div>
                    <div class="field">
                        <span class="n">04</span>
                        <div>
                            <label class="eyebrow" for="<%= txtContent.ClientID %>">Mesajın</label>
                            <asp:TextBox ID="txtContent" runat="server" TextMode="MultiLine" Rows="3" placeholder="Merhaba, ..." />
                        </div>
                    </div>
                </div>

                <div class="form-foot">
                    <p>Gönder'e bastığında mesajın kontrol edilir ve kaydedilir.</p>
                    <asp:Button ID="btnSend" runat="server" Text="Mesajı gönder  →" CssClass="btn" OnClick="btnSend_Click" />
                </div>
            </div>

        </div>
    </section>

</asp:Content>
