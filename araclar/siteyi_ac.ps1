# Siteyi Visual Studio açmadan IIS Express ile başlatır ve tarayıcıda açar.
param([int]$Port = 51850, [switch]$TarayiciAcma)
[Console]::OutputEncoding = [Text.Encoding]::UTF8
$kok   = Split-Path -Parent $PSScriptRoot
$site  = Join-Path $kok 'YagizGulsen\YagizGulsen.UI'
$adres = "http://localhost:$Port/"

function Dur($satirlar) {
    Write-Host ''
    Write-Host "  $($satirlar[0])" -ForegroundColor Red
    $satirlar | Select-Object -Skip 1 | ForEach-Object { Write-Host "  $_" }
    exit 1
}

Write-Host ''
Write-Host '  YagizGulsen - site açılıyor' -ForegroundColor Cyan

$iis = @("$env:ProgramFiles\IIS Express\iisexpress.exe", "${env:ProgramFiles(x86)}\IIS Express\iisexpress.exe") |
       Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $iis) { Dur @('IIS Express bulunamadı.', 'Visual Studio''yu "ASP.NET ve web geliştirme" seçeneğiyle kur, sonra yeniden dene.') }

# Veritabanı hazır mı? Sitenin kullandığı bağlantı cümlesiyle denenir.
[xml]$cfg = [IO.File]::ReadAllText((Join-Path $site 'Web.config'))
$cs = ($cfg.configuration.connectionStrings.add | Where-Object { $_.name -eq 'YagizGulsenConnection' }).connectionString
try { $b = New-Object System.Data.SqlClient.SqlConnection "$cs;Connect Timeout=60"; $b.Open(); $b.Close() }
catch { Dur @('Veritabanına bağlanılamadı.', 'Önce 1_VERITABANINI_KUR.bat dosyasını çalıştır.') }

$dolu = [Net.NetworkInformation.IPGlobalProperties]::GetIPGlobalProperties().GetActiveTcpListeners() | Where-Object { $_.Port -eq $Port }
if ($dolu) { Dur @("$Port numaralı port kullanımda.", "Site zaten açık olabilir: $adres", 'Değilse daha önce açtığın siyah pencereyi kapatıp yeniden dene.') }

$p = Start-Process -FilePath $iis -ArgumentList "/path:`"$site`"", "/port:$Port", '/systray:false' -NoNewWindow -PassThru -RedirectStandardOutput "$env:TEMP\YagizGulsen_site.txt"
$acildi = $false
for ($i = 0; $i -lt 60 -and -not $p.HasExited; $i++) {
    try {
        $r = [Net.WebRequest]::Create($adres); $r.Proxy = $null; $r.Timeout = 60000
        $r.GetResponse().Close(); $acildi = $true; break
    }
    catch [Net.WebException] {
        if ($_.Exception.Response) { break }   # sunucu cevap verdi ama hata sayfası döndü
        Start-Sleep -Milliseconds 500
    }
}
if (-not $acildi) {
    if (-not $p.HasExited) { $p.Kill() }
    Dur @('Site açılamadı.', 'YagizGulsen\YagizGulsen.sln dosyasını Visual Studio ile açıp F5''e bas; hata orada ayrıntılı görünür.')
}

Write-Host ''
Write-Host "  TAMAM. Site açık: $adres" -ForegroundColor Green
Write-Host "  Yönetim paneli:  ${adres}Admin/Login.aspx   (admin / 123456)"
Write-Host '  Siteyi kapatmak için bu pencereyi kapat.'
if (-not $TarayiciAcma) { Start-Process $adres }
$p.WaitForExit()
