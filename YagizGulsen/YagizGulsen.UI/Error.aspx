<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Error.aspx.cs" Inherits="YagizGulsen.UI.ErrorPage" %>

<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Bir sorun oluştu</title>
    <link rel="icon" type="image/svg+xml" href="<%= ResolveUrl("~/Content/favicon.svg") %>" />
    <link href="<%= ResolveUrl("~/Content/fonts/fonts.css?v=7") %>" rel="stylesheet" />
    <link href="<%= ResolveUrl("~/Content/site.css?v=7") %>" rel="stylesheet" />
</head>
<body>
    <main class="container lost">
        <p class="eyebrow">HATA / BİR SORUN OLUŞTU</p>
        <h1 class="lost-title">Bir şey <em>ters gitti.</em></h1>
        <p class="lead">İsteğin tamamlanamadı. Geri dönüp yeniden dene. Bir formu gönderiyorsan metinde &lt; işareti olmadığından emin ol. Sorun sürerse veritabanı bağlantısı kapalı olabilir.</p>
        <a class="btn btn-dark" href="<%= ResolveUrl("~/Default.aspx") %>">Anasayfaya dön</a>
    </main>
</body>
</html>
