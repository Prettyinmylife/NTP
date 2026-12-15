# Bu bilgisayardaki SQL Server'ı bulur, YagizGulsenDb veritabanını kurar,
# gerekirse Web.config içindeki sunucu adını düzeltir. Tekrar çalıştırmak zararsızdır.
param([string]$Sunucu)
[Console]::OutputEncoding = [Text.Encoding]::UTF8
$kok    = Split-Path -Parent $PSScriptRoot
$script = Join-Path $kok 'YagizGulsen\Database\YagizGulsenDb.sql'
$config = Join-Path $kok 'YagizGulsen\YagizGulsen.UI\Web.config'

function Baglan($ad, $sure) {
    $b = New-Object System.Data.SqlClient.SqlConnection "Data Source=$ad;Initial Catalog=master;Integrated Security=True;Connect Timeout=$sure"
    $b.Open()
    return $b
}

Write-Host ''
Write-Host '  YagizGulsen - veritabanı kurulumu' -ForegroundColor Cyan
Write-Host ''

# 0) İnternetten indirilen dosyalardaki Windows engelini kaldır (yoksa site DLL'leri yükleyemez)
Get-ChildItem $kok -Recurse -File | Unblock-File -ErrorAction SilentlyContinue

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
foreach ($ad in $adaylar) {
    Write-Host "  SQL Server deneniyor: $ad"
    try { $baglanti = Baglan $ad 60; $Sunucu = $ad; break }
    catch { Write-Host '    bağlanılamadı.' -ForegroundColor DarkGray }
}

if (-not $baglanti) {
    Write-Host ''
    Write-Host '  SQL Server bulunamadı.' -ForegroundColor Red
    Write-Host '  Visual Studio Installer > Değiştir > Tek tek bileşenler bölümünden'
    Write-Host '  "SQL Server Express LocalDB" seçeneğini kur, sonra bu dosyayı yeniden çalıştır.'
    exit 1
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
    Write-Host ''
    Write-Host '  Veritabanı kurulamadı. SQL Server şu hatayı verdi:' -ForegroundColor Red
    Write-Host "  $($_.Exception.GetBaseException().Message)"
    exit 1
}
finally { $baglanti.Close() }

if ($tablo -ne 6) {
    Write-Host "  6 tablo bekleniyordu, $tablo tablo var." -ForegroundColor Red
    exit 1
}

# 3) Sitenin bağlanacağı sunucu adını Web.config'e yaz (farklıysa)
$metin = [IO.File]::ReadAllText($config)
$yeni  = [regex]::Replace($metin, 'Data Source=[^;"]+;Initial Catalog=', { "Data Source=$Sunucu;Initial Catalog=" })
if ($yeni -ne $metin) {
    (Get-Item $config).IsReadOnly = $false
    [IO.File]::WriteAllText($config, $yeni, (New-Object Text.UTF8Encoding $false))
    Write-Host "  Web.config güncellendi: Data Source=$Sunucu"
}

Write-Host ''
Write-Host "  TAMAM. YagizGulsenDb hazır ($tablo tablo, $proje proje kaydı)." -ForegroundColor Green
Write-Host "  Sunucu: $Sunucu"
Write-Host '  Sıradaki adım: 2_SITEYI_AC.bat'
exit 0
