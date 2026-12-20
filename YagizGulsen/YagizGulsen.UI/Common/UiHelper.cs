using System;
using System.Collections.Generic;
using System.Globalization;
using System.Text;
using System.Web;

namespace YagizGulsen.UI.Common
{
    // Sayfalarda tekrar eden küçük HTML parçalarını üreten yardımcı sınıf.
    // Kullanıcıdan / veritabanından gelen her metin HtmlEncode edilir (güvenlik).
    public static class UiHelper
    {
        private static readonly CultureInfo Turkish = new CultureInfo("tr-TR");

        // Logo: adın ve soyadın baş harfleri, küçük harfle ("Yağız Gülsen" -> "yg")
        public static string Initials(string fullName)
        {
            string[] words = (fullName ?? "").Split(new[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
            if (words.Length == 0)
            {
                return "p";
            }
            string letters = words[0].Substring(0, 1);
            if (words.Length > 1)
            {
                letters += words[words.Length - 1].Substring(0, 1);
            }
            return letters.ToLower(Turkish);
        }

        // Soyadı dışındaki kelimeler ("Yağız Gülsen" -> "Yağız"); tek kelimeyse kendisi
        public static string FirstName(string fullName)
        {
            string name = (fullName ?? "").Trim();
            int space = name.LastIndexOf(' ');
            return space < 0 ? name : name.Substring(0, space);
        }

        // Sayılar iki haneli yazılır: 3 -> "03"
        public static string TwoDigits(int number)
        {
            return number.ToString("00");
        }

        // Proje kartının üst kısmı: görseli varsa ekran görüntüsü, yoksa projenin adı.
        // Zemin rengi Id'ye göre 4 renkten biri olur; etikette sıra numarası ve kategori yazar.
        public static string ProjectArt(int order, object id, object title, object imageUrl, object categoryName)
        {
            string[] tones = { "art-lime", "art-lilac", "art-peach", "art-blue" };
            string tone = tones[Convert.ToInt32(id) % tones.Length];
            string image = ImagePath(Convert.ToString(imageUrl));

            string inside;
            if (image != "")
            {
                inside = "<div class=\"browser-mock\"><div class=\"browser-dots\">&#9679; &#9679; &#9679;</div>" +
                         "<img src=\"" + HttpUtility.HtmlAttributeEncode(image) + "\" alt=\"\" loading=\"lazy\" /></div>";
            }
            else
            {
                inside = "<div class=\"mock-window\"><b>" + HttpUtility.HtmlEncode(title) + "</b>" +
                         "<small>" + HttpUtility.HtmlEncode(categoryName) + "</small></div>";
            }

            return "<div class=\"project-art " + tone + "\" aria-hidden=\"true\">" +
                   "<span class=\"art-label\">" + TwoDigits(order) + " &mdash; " + HttpUtility.HtmlEncode(categoryName) + "</span>" +
                   inside + "</div>";
        }

        // Projenin linki varsa yuvarlak ok bağlantısı, yoksa boş
        public static string ProjectLink(object projectUrl, object title)
        {
            string url = Convert.ToString(projectUrl);
            if (!IsWebAddress(url))
            {
                return "";
            }
            return "<a class=\"round-arrow\" href=\"" + HttpUtility.HtmlAttributeEncode(url) + "\" target=\"_blank\" rel=\"noopener\" " +
                   "aria-label=\"" + HttpUtility.HtmlAttributeEncode(Convert.ToString(title)) + " projesini incele\">&#8599;</a>";
        }

        // Yetenek seviyesi (0-100) ziyaretçiye yüzde yerine kelimeyle gösterilir
        public static string LevelName(int level)
        {
            if (level >= 80) { return "İleri"; }
            if (level >= 60) { return "İyi"; }
            if (level >= 40) { return "Orta"; }
            return "Başlangıç";
        }

        // Resim adresi: internet adresi olduğu gibi kalır, "Content/images/..." sitenin köküne göre tamamlanır
        public static string ImagePath(string imageUrl)
        {
            if (string.IsNullOrWhiteSpace(imageUrl))
            {
                return "";
            }
            string siteRoot = VirtualPathUtility.AppendTrailingSlash(HttpRuntime.AppDomainAppVirtualPath);
            return IsWebAddress(imageUrl) ? imageUrl : siteRoot + imageUrl.TrimStart('~', '/');
        }

        // Yalnız http ve https adresleri bağlantı olarak basılır ("javascript:" gibi adresler basılmaz)
        public static bool IsWebAddress(string url)
        {
            return url != null &&
                   (url.StartsWith("https://", StringComparison.OrdinalIgnoreCase) ||
                    url.StartsWith("http://", StringComparison.OrdinalIgnoreCase));
        }

        // "https://www.github.com/yagiz/" -> "github.com/yagiz"
        public static string ShortUrl(string url)
        {
            if (string.IsNullOrWhiteSpace(url))
            {
                return "";
            }
            string text = url.Trim();
            foreach (string prefix in new[] { "https://", "http://", "www." })
            {
                if (text.StartsWith(prefix, StringComparison.OrdinalIgnoreCase))
                {
                    text = text.Substring(prefix.Length);
                }
            }
            return text.TrimEnd('/');
        }

        // İş katmanından gelen hata listesini kutu içinde gösterir
        public static string ErrorNotice(IEnumerable<string> errors)
        {
            var html = new StringBuilder();
            html.Append("<div class=\"notice notice-error\" role=\"alert\"><span class=\"notice-ico\">!</span><div>");
            html.Append("<strong>Lütfen şunları kontrol et</strong><ul>");
            foreach (string error in errors)
            {
                html.Append("<li>").Append(HttpUtility.HtmlEncode(error)).Append("</li>");
            }
            html.Append("</ul></div></div>");
            return html.ToString();
        }

        // Başarılı işlem mesajı
        public static string SuccessNotice(string message)
        {
            return "<div class=\"notice notice-success\" role=\"status\"><span class=\"notice-ico\">&#10003;</span><div>" +
                   HttpUtility.HtmlEncode(message) + "</div></div>";
        }
    }
}
