using System;
using System.Text.RegularExpressions;

namespace YagizGulsen.Business.ValidationRules
{
    // Birden çok doğrulama sınıfının ortak kullandığı güvenlik kuralları.
    // FluentValidation'da .Must(...) ile çağrılır.
    public static class TextRules
    {
        // Link alanları yalnız http veya https ile başlayabilir.
        // Böylece "javascript:..." gibi, tıklayınca kod çalıştıran adresler kaydedilemez (XSS önlemi).
        public static bool IsEmptyOrWebAddress(string text)
        {
            if (string.IsNullOrWhiteSpace(text))
            {
                return true;
            }

            Uri uri;
            return Uri.TryCreate(text, UriKind.Absolute, out uri) &&
                   (uri.Scheme == Uri.UriSchemeHttp || uri.Scheme == Uri.UriSchemeHttps);
        }

        // Resimler ya internetten (http/https) ya da projenin kendi Content klasöründen gelebilir.
        public static bool IsEmptyOrImageAddress(string text)
        {
            return IsEmptyOrWebAddress(text) ||
                   (text.StartsWith("Content/", StringComparison.OrdinalIgnoreCase) && !text.Contains(".."));
        }

        // Metinde <script>, <b>, </a> gibi bir HTML etiketi var mı?
        public static bool HasNoHtmlTag(string text)
        {
            return !Regex.IsMatch(text ?? "", "<[a-zA-Z/!?]");
        }
    }
}
