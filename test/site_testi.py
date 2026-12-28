import sys,re,html,urllib.request,urllib.parse,urllib.error,http.cookiejar
from html.parser import HTMLParser
U=sys.argv[1].rstrip('/'); YAZ=sys.argv[2]=='yaz'
sys.stdout.reconfigure(encoding='utf-8')
hata=0
def ok(ad,kosul,ek=''):
    global hata
    if not kosul: hata+=1
    print(('TAMAM ' if kosul else 'HATA  ')+ad,ek)
class F(HTMLParser):
    def __init__(s): super().__init__(); s.f={}; s.sub={}; s.sel=None; s.ta=None; s.url=set()
    def handle_starttag(s,t,a):
        a=dict(a)
        for k in('src','href'):
            if a.get(k): s.url.add(a[k])
        for m in re.findall(r"url\(['\"]?([^'\")]+)",a.get('style') or ''): s.url.add(m)
        n=a.get('name')
        if t=='input' and n:
            if a.get('type')=='submit': s.sub[n]=a.get('value','')
            else: s.f[n]=a.get('value') or ''
        if t=='select': s.sel=n
        if t=='option' and s.sel and (s.sel not in s.f or 'selected' in a): s.f[s.sel]=a.get('value','')
        if t=='textarea': s.ta=n; s.f[n]=''
    def handle_endtag(s,t):
        if t=='select': s.sel=None
        if t=='textarea': s.ta=None
    def handle_data(s,d):
        if s.ta: s.f[s.ta]+=d
def yeni():
    return urllib.request.build_opener(urllib.request.ProxyHandler({}),urllib.request.HTTPCookieProcessor(http.cookiejar.CookieJar()))
def git(o,p,d=None):
    try: r=o.open(p if p.startswith('http') else U+p, urllib.parse.urlencode(d).encode() if d is not None else None, timeout=90); c=r.status
    except urllib.error.HTTPError as e: r=e; c=e.code
    b=r.read(); return c,b.decode('utf-8','replace'),r.geturl()
def gonder(o,p,deg,dugme=None,hedef=None,sayfa=None):
    t=sayfa or git(o,p)[1]; f=F(); f.feed(t); d=dict(f.f)
    for k,v in deg.items():
        n=[x for x in d if x.endswith('$'+k) or x==k]; assert n,(k,list(d)); d[n[0]]=v
    if dugme: n=[x for x in f.sub if x.endswith(dugme)]; d[n[0]]=f.sub[n[0]]
    if hedef: d['__EVENTTARGET']=hedef; d['__EVENTARGUMENT']=''
    return git(o,p,d)
def satir(t,metin,yazi):
    # metni iceren satirdaki (tr/article) baglantinin postback hedefi
    for b in re.findall(r'<tr>.*?</tr>|<article.*?</article>',t,re.S):
        if metin in html.unescape(b):
            for m in re.findall(r'<a [^>]*>[^<]*</a>',b):
                if html.unescape(m).endswith('>'+yazi+'</a>'): return re.search(r"__doPostBack\('([^']+)'",html.unescape(m)).group(1)
o=yeni(); varlik=set()
for p in ['/','/About.aspx','/Projects.aspx','/Skills.aspx','/Contact.aspx','/Admin/Login.aspx']:
    c,t,g=git(o,p); f=F(); f.feed(t)
    ok('sayfa '+p,c==200 and '__VIEWSTATE' in t and 'Server Error' not in t,f'{c} {len(t)}')
    for u in f.url:
        a=urllib.parse.urljoin(U+p,u)
        if a.startswith(U) and '#' not in u and 'Logout' not in u: varlik.add(a)
kotu=[(a,git(o,a)[0]) for a in sorted(varlik) if git(o,a)[0]!=200]
ok('ic baglanti/resim/css/js',not kotu,f'{len(varlik)} adres {kotu}')
c,t,g=git(o,'/olmayan-sayfa.aspx'); ok('404 sayfasi',c==404 and 'Server Error' not in t,c)
c,t,g=git(o,'/Admin/Projects.aspx'); ok('girissiz panel kapali','Login.aspx' in g,g)
c,t,g=gonder(yeni(),'/Admin/Login.aspx',{'txtUserName':'admin','txtPassword':'yanlis1'},'btnLogin'); ok('yanlis sifre reddi','Login.aspx' in g and c==200)
a=yeni(); c,t,g=gonder(a,'/Admin/Login.aspx',{'txtUserName':'admin','txtPassword':'123456'},'btnLogin'); ok('admin girisi','Admin/Default' in g,g)
for p in ['Default','About','Categories','Projects','Skills','Messages','Password']:
    c,t,g=git(a,f'/Admin/{p}.aspx'); ok('panel '+p,c==200 and p in g and 'Server Error' not in t,c)
if YAZ:
    c,t,g=gonder(o,'/Contact.aspx',{'txtFullName':'','txtEmail':'bozuk','txtSubject':'','txtContent':''},'btnSend'); ok('bos mesaj reddi',c==200 and 'Mesajın ulaştı' not in html.unescape(t))
    c,t,g=gonder(o,'/Contact.aspx',{'txtFullName':'Deneme','txtEmail':'a@example.com','txtSubject':'EtiketliKonu','txtContent':'<b>deneme</b> içerik'},'btnSend'); ok('HTML etiketli mesaj reddi','HTML etiketi' in html.unescape(t))
    c,t,g=gonder(o,'/Contact.aspx',{'txtFullName':'Deneme Çğışöü','txtEmail':'a@example.com','txtSubject':'KonuŞĞ1','txtContent':'Merhaba, bu bir deneme mesajıdır.'},'btnSend'); ok('mesaj gonderme',c==200 and 'Mesajın ulaştı' in html.unescape(t),c)
    t=git(a,'/Admin/Messages.aspx')[1]; ok('mesaj panelde','KonuŞĞ1' in html.unescape(t))
    c,t,g=gonder(a,'/Admin/Messages.aspx',{},hedef=satir(t,'KonuŞĞ1','Okundu işaretle')); ok('okundu isaretle',c==200 and 'KonuŞĞ1' in html.unescape(t) and satir(t,'KonuŞĞ1','Okundu işaretle') is None)
    c,t,g=gonder(a,'/Admin/Messages.aspx',{},hedef=satir(t,'KonuŞĞ1','Sil')); ok('mesaj sil',c==200 and 'KonuŞĞ1' not in html.unescape(t))
    kat=re.search(r'<option[^>]*value=.(\d+).[^>]*>Web<',git(a,'/Admin/Projects.aspx')[1]).group(1)
    c,t,g=gonder(a,'/Admin/Projects.aspx',{'txtTitle':'KategorisizProje','txtDescription':'Deneme açıklaması burada'},'btnSave'); ok('kategorisiz proje reddi','kategori seçin' in html.unescape(t) and satir(t,'KategorisizProje','Sil') is None)
    for sayfa,ekle,ad,yeni_ad,alan in [('Categories',{'txtName':'DenemeKat'},'DenemeKat','DenemeKat2','txtName'),('Skills',{'txtName':'DenemeYet','txtLevel':'55'},'DenemeYet','DenemeYet2','txtName'),('Projects',{'txtTitle':'DenemeProje','txtDescription':'Deneme açıklaması burada','txtProjectUrl':'https://example.com/x','ddlCategory':kat},'DenemeProje','DenemeProje2','txtTitle')]:
        p=f'/Admin/{sayfa}.aspx'
        c,t,g=gonder(a,p,ekle,'btnSave'); ok(sayfa+' ekle',c==200 and satir(t,ad,'Sil') is not None,c)
        if sayfa=='Projects': ok('yeni proje sitede','DenemeProje' in git(o,'/')[1] and 'DenemeProje' in git(o,'/Projects.aspx')[1])
        c,t,g=gonder(a,p,{},hedef=satir(t,ad,'Düzenle')); c,t,g=gonder(a,p,{alan:yeni_ad},'btnSave',sayfa=t); ok(sayfa+' guncelle',c==200 and satir(t,yeni_ad,'Sil') is not None,c)
        c,t,g=gonder(a,p,{},hedef=satir(t,yeni_ad,'Sil')); ok(sayfa+' sil',c==200 and satir(t,yeni_ad,'Sil') is None,c)
    t=git(a,'/Admin/Categories.aspx')[1]; c,t,g=gonder(a,'/Admin/Categories.aspx',{},hedef=satir(t,'Web','Sil')); ok('dolu kategori silinmiyor',c==200 and satir(t,'Web','Sil') is not None)
    c,t,g=gonder(a,'/Admin/About.aspx',{'txtFullName':''},'btnSave'); ok('bos hakkimda reddi','boş olamaz' in html.unescape(t))
    c,t,g=gonder(a,'/Admin/About.aspx',{'txtTitle':'Deneme Ünvanı','txtGithubUrl':'https://github.com/deneme'},'btnSave'); ok('hakkimda guncelle',c==200 and 'Deneme Ünvanı' in html.unescape(git(o,'/About.aspx')[1]+git(o,'/')[1]))
    c,t,g=gonder(a,'/Admin/Password.aspx',{'txtCurrent':'123456','txtNew':'Deneme12345','txtRepeat':'Deneme12345'},'btnSave'); 
    b=yeni(); c,t,g=gonder(b,'/Admin/Login.aspx',{'txtUserName':'admin','txtPassword':'Deneme12345'},'btnLogin'); ok('sifre degistirme','Admin/Default' in g,g)
print('SONUC: hata sayisi',hata)
sys.exit(1 if hata else 0)
