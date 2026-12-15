using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Web;

namespace YagizGulsen.UI.Common
{
    // Sayfalarda tekrar eden küçük HTML parçalarını üreten yardımcı sınıf.
    // Kullanıcıdan / veritabanından gelen her metin HtmlEncode edilir (güvenlik).
    public static class UiHelper
    {
        // Anasayfadaki büyük isim: son kelime italik yazılır.  "Yağız Gülsen" -> Yağız / *Gülsen*
        public static string HeroName(string fullName)
        {
            string[] words = (fullName ?? "").Split(new[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
            if (words.Length == 0)
            {
                return "<span class=\"line\"><span>Portfolyo</span></span>";
            }
            if (words.Length == 1)
            {
                return "<span class=\"line\"><span>" + HttpUtility.HtmlEncode(words[0]) + "</span></span>";
            }

            string first = string.Join(" ", words.Take(words.Length - 1));
            string last = words[words.Length - 1];
            return "<span class=\"line\"><span>" + HttpUtility.HtmlEncode(first) + "</span></span>" +
                   "<span class=\"line\"><span><em>" + HttpUtility.HtmlEncode(last) + "</em></span></span>";
        }

        // Projenin linki varsa "İncele" bağlantısı, yoksa sade bir çizgi
        public static string ProjectLink(object projectUrl)
        {
            string url = Convert.ToString(projectUrl);
            if (string.IsNullOrWhiteSpace(url))
            {
                return "<span class=\"work-link is-empty\">&mdash;</span>";
            }
            return "<a class=\"work-link\" href=\"" + HttpUtility.HtmlAttributeEncode(url) + "\" target=\"_blank\" rel=\"noopener\">" +
                   "İncele <span class=\"arrow\">&#8599;</span></a>";
        }

        // Proje görseli (fareyle üzerine gelince önizleme olarak gösterilir)
        public static string ImageAttr(object imageUrl)
        {
            return HttpUtility.HtmlAttributeEncode(Convert.ToString(imageUrl));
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
