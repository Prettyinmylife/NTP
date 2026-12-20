using System;
using System.Web;
using System.Web.Caching;

namespace YagizGulsen.UI.Common
{
    // Bir işlemin aynı bilgisayardan (IP) kaç kez denendiğini sayar.
    // Giriş ekranında şifre denemeyi, iletişim formunda mesaj yağmurunu engeller.
    // Sayaç sunucu belleğinde (Cache) durur ve süre dolunca kendiliğinden silinir.
    public static class AttemptLimiter
    {
        public static bool IsBlocked(string action, int limit)
        {
            return Count(action) >= limit;
        }

        public static void Add(string action, int minutes)
        {
            HttpRuntime.Cache.Insert(Key(action), Count(action) + 1, null,
                                     DateTime.UtcNow.AddMinutes(minutes), Cache.NoSlidingExpiration);
        }

        public static void Clear(string action)
        {
            HttpRuntime.Cache.Remove(Key(action));
        }

        private static int Count(string action)
        {
            object count = HttpRuntime.Cache[Key(action)];
            return count == null ? 0 : (int)count;
        }

        private static string Key(string action)
        {
            return action + ":" + HttpContext.Current.Request.UserHostAddress;
        }
    }
}
