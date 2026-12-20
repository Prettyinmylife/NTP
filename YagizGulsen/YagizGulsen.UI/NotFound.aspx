<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="NotFound.aspx.cs" Inherits="YagizGulsen.UI.NotFound" %>

<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Sayfa bulunamadı</title>
    <link rel="icon" type="image/svg+xml" href="<%= ResolveUrl("~/Content/favicon.svg") %>" />
    <link href="<%= ResolveUrl("~/Content/fonts/fonts.css?v=7") %>" rel="stylesheet" />
    <link href="<%= ResolveUrl("~/Content/site.css?v=7") %>" rel="stylesheet" />
</head>
<body>
    <main class="container lost">
        <p class="eyebrow">404 / SAYFA BULUNAMADI</p>
        <h1 class="lost-title">Bu sayfa yok<span class="accent">.</span></h1>
        <p class="lead">Aradığın sayfa yok ya da taşınmış. Adresi kontrol et veya anasayfadan devam et.</p>
        <a class="btn btn-dark" href="<%= ResolveUrl("~/Default.aspx") %>">Anasayfaya dön</a>
    </main>
</body>
</html>
