# Bu bilgisayardaki SQL Server'ı bulur, YagizGulsenDb veritabanını kurar,
# gerekirse Web.config içindeki sunucu adını düzeltir. Tekrar çalıştırmak zararsızdır.
# İki yerden çağrılır: 1_VERITABANINI_KUR.bat ve (-Derleme ile) Visual Studio'da her derleme.
param([string]$Sunucu, [switch]$Derleme)
[Console]::OutputEncoding = [Text.Encoding]::UTF8
$cozum  = Split-Path -Parent $PSScriptRoot
$script = Join-Path $PSScriptRoot 'YagizGulsenDb.sql'
$config = Join-Path $cozum 'YagizGulsen.UI\Web.config'
$kok    = Split-Path -Parent $cozum
if (-not (Test-Path (Join-Path $kok '2_SITEYI_AC.bat'))) { $kok = $cozum }

function Baglan($ad, $sure) {
    $b = New-Object System.Data.SqlClient.SqlConnection "Data Source=$ad;Initial Catalog=master;Integrated Security=True;Connect Timeout=$sure"
    $b.Open()
    return $b
}

function Dur($baslik, $satirlar) {
    # Bu biçimdeki satırı Visual Studio "Hata Listesi"nde gösterir
    if ($Derleme) { Write-Host "Veritabani : error VT001: $baslik $($satirlar -join ' ')"; exit 1 }
    Write-Host ''
    Write-Host "  $baslik" -ForegroundColor Red
    $satirlar | ForEach-Object { Write-Host "  $_" }
    exit 1
}

if (-not $Derleme) {
    Write-Host ''
    Write-Host '  YagizGulsen - veritabanı kurulumu' -ForegroundColor Cyan
    Write-Host ''
}

# 0) İnternetten indirilen dosyalardaki Windows engelini kaldır (yoksa site DLL'leri yükleyemez)
Get-ChildItem $kok -Recurse -File | Unblock-File -ErrorAction SilentlyContinue

# Derlemede: veritabanı zaten hazırsa hiçbir şeye dokunma (silinen örnek kayıtlar geri gelmesin)
if ($Derleme) {
    try {
        $cs = ([xml][IO.File]::ReadAllText($config)).configuration.connectionStrings.add |
              Where-Object { $_.name -eq 'YagizGulsenConnection' } | ForEach-Object { $_.connectionString }
        $b = New-Object System.Data.SqlClient.SqlConnection "$cs;Connect Timeout=30"
        $b.Open()
        $k = $b.CreateCommand()
        $k.CommandText = "SELECT COUNT(*) FROM sys.tables WHERE name IN ('About','Category','Project','Skill','Message','Admin')"
        $hazir = [int]$k.ExecuteScalar() -eq 6
        $b.Close()
        if ($hazir) { exit 0 }
    }
    catch { }   # veritabanı ya da sunucu yok: aşağıda kurulur
}

# 1) Denenecek sunucular: önce LocalDB (Visual Studio ile gelir), sonra kurulu SQL Server'lar
if ($Sunucu) { $adaylar = @($Sunucu) }
else {
    $adaylar = @('(localdb)\MSSQLLocalDB')
    Get-Service -Name 'MSSQLSERVER', 'MSSQL$*' -ErrorAction SilentlyContinue | ForEach-Object {
        if ($_.Name -eq 'MSSQLSERVER') { $adaylar += 'localhost' }
        else { $adaylar += '.\' + $_.Name.Substring(6) }
    }
}

$baglanti = $null
$neden = ''
foreach ($ad in $adaylar) {
    Write-Host "  SQL Server deneniyor: $ad"
    # Yeni kurulan LocalDB ilk açılışta kendi dosyalarını hazırlar, ilk deneme süreye takılabilir
    $deneme = if ($ad -like '(localdb)*') { 3 } else { 1 }
    for ($i = 1; $i -le $deneme -and -not $baglanti; $i++) {
        try { $baglanti = Baglan $ad 60; $Sunucu = $ad }
        catch {
            if (-not $neden) { $neden = $_.Exception.GetBaseException().Message }
            Write-Host '    bağlanılamadı.' -ForegroundColor DarkGray
        }
    }
    if ($baglanti) { break }
}

if (-not $baglanti) {
    Dur 'SQL Server bulunamadı ya da açılamadı.' @(
        'Visual Studio Installer > Değiştir > Tek tek bileşenler bölümünden',
        '"SQL Server Express LocalDB" seçeneğini kur, sonra yeniden dene.',
        "Ayrıntı: $neden")
}

# 2) SQL scriptini GO satırlarından bölüp sırayla çalıştır
try {
    $sql = [IO.File]::ReadAllText($script, [Text.Encoding]::UTF8)
    foreach ($parca in [regex]::Split($sql, '(?im)^\s*GO\s*$')) {
        if ($parca.Trim()) {
            $k = $baglanti.CreateCommand(); $k.CommandText = $parca; $k.CommandTimeout = 120
            [void]$k.ExecuteNonQuery()
        }
    }
    $k = $baglanti.CreateCommand()
    $k.CommandText = "SELECT COUNT(*) FROM YagizGulsenDb.sys.tables WHERE name IN ('About','Category','Project','Skill','Message','Admin')"
    $tablo = [int]$k.ExecuteScalar()
    $k.CommandText = 'SELECT COUNT(*) FROM YagizGulsenDb.dbo.Project'
    $proje = [int]$k.ExecuteScalar()
}
catch {
    Dur 'Veritabanı kurulamadı. SQL Server şu hatayı verdi:' @($_.Exception.GetBaseException().Message)
}
finally { $baglanti.Close() }

if ($tablo -ne 6) {
    Dur "6 tablo bekleniyordu, $tablo tablo var." @()
}

# 3) Sitenin bağlanacağı sunucu adını Web.config'e yaz (farklıysa)
$metin = [IO.File]::ReadAllText($config)
$yeni  = [regex]::Replace($metin, 'Data Source=[^;"]+;Initial Catalog=', { "Data Source=$Sunucu;Initial Catalog=" })
if ($yeni -ne $metin) {
    (Get-Item $config).IsReadOnly = $false
    [IO.File]::WriteAllText($config, $yeni, (New-Object Text.UTF8Encoding $false))
    Write-Host "  Web.config güncellendi: Data Source=$Sunucu"
}

if ($Derleme) { Write-Host "  YagizGulsenDb kuruldu ($Sunucu)."; exit 0 }
Write-Host ''
Write-Host "  TAMAM. YagizGulsenDb hazır ($tablo tablo, $proje proje kaydı)." -ForegroundColor Green
Write-Host "  Sunucu: $Sunucu"
Write-Host '  Sıradaki adım: 2_SITEYI_AC.bat'
exit 0
