# Geçici test: sıfır makinede KUR_VE_CALISTIR.bat
param([string]$Klasor, [switch]$Yukselt, [switch]$Konteyner, [switch]$TamTest)
$ErrorActionPreference = 'Stop'
if ($Konteyner) {
  # Konteynerde ekran oturumu yok; ASP.NET bu yüzden kullanıcının TEMP klasörüne geçemez, kendi klasörünü ister.
  foreach ($d in 'Framework64', 'Framework') { [void](New-Item -ItemType Directory -Force "$env:SystemRoot\Microsoft.NET\$d\v4.0.30319\Temporary ASP.NET Files") }
}
if ($Yukselt) {
  $g = "$Klasor\araclar\gereksinimleri_kur.ps1"
  $t = [IO.File]::ReadAllText($g); $y = $t.Replace('if ($yonetici) {', 'if ($false) {'); if ($y -eq $t) { throw 'degismedi' }
  [IO.File]::WriteAllText($g, $y, (New-Object Text.UTF8Encoding $true))
}
$log = "$env:TEMP\kur_log.txt"; Remove-Item $log -ErrorAction SilentlyContinue
$bas = Get-Date
$p = Start-Process cmd.exe "/c `"`"$Klasor\KUR_VE_CALISTIR.bat`" -TarayiciAcma > `"$log`" 2>&1 < NUL`"" -PassThru -WindowStyle Hidden
$ok = $false
while (((Get-Date) - $bas).TotalMinutes -lt 15) {
  Start-Sleep 3
  if ((Test-Path $log) -and ((Get-Content $log -Raw -Encoding UTF8) -match 'TAMAM\. Site')) { $ok = $true; break }
  if ($p.HasExited) { break }
}
"--- cikti ($([int]((Get-Date)-$bas).TotalSeconds) sn)"; Get-Content $log -Encoding UTF8
if (-not $ok) {
  '--- iisexpress cikti'; Get-Content "$env:TEMP\YagizGulsen_site.txt" -EA SilentlyContinue | Select -Last 40
  $s = "$Klasor\YagizGulsen\YagizGulsen.UI"
  $w = [IO.File]::ReadAllText("$s\Web.config"); [IO.File]::WriteAllText("$s\Web.config", $w.Replace('customErrors mode="On"','customErrors mode="Off"').Replace('errorMode="Custom"','errorMode="Detailed"'))
  $q = Start-Process "$env:ProgramFiles\IIS Express\iisexpress.exe" "/path:`"$s`" /port:51850 /systray:false /trace:e" -PassThru -NoNewWindow -RedirectStandardOutput "$env:TEMP\o.txt" -RedirectStandardError "$env:TEMP\e.txt"
  Start-Sleep 6; "cikti mi: $($q.HasExited) kod: $($q.ExitCode)"
  try { (Invoke-WebRequest 'http://localhost:51850/' -UseBasicParsing -TimeoutSec 90).StatusCode }
  catch { "ISTEK: $($_.Exception.Message)"; if ($_.Exception.Response) { $g=$_.Exception.Response.GetResponseStream(); $g.Position=0; $b=(New-Object IO.StreamReader $g).ReadToEnd(); ($b -replace '(?s)<style.*?</style>','' -replace '<[^>]+>',' ' -replace '\s+',' ').Substring(0,[Math]::Min(3500,($b -replace '(?s)<style.*?</style>','' -replace '<[^>]+>',' ' -replace '\s+',' ').Length)) } }
  '--- o'; Get-Content "$env:TEMP\o.txt" | Select -Last 30; '--- e'; Get-Content "$env:TEMP\e.txt" -EA SilentlyContinue
  '--- olay'; Get-WinEvent -FilterHashtable @{LogName='Application';Id=1309} -MaxEvents 1 -EA SilentlyContinue | % { ($_.Properties | % { $_.Value }) -join "`n" } | % { $_.Substring(0,[Math]::Min(3500,$_.Length)) }
  '--- localdb'; Get-ChildItem "$env:LOCALAPPDATA\Microsoft\Microsoft SQL Server Local DB\Instances\MSSQLLocalDB\error.log" -EA SilentlyContinue | % { Get-Content $_.FullName -Tail 25 }
  throw 'SITE ACILMADI' }
$u = 'http://localhost:51850'
foreach ($s in @(@('/','Yağız'),@('/About.aspx','Yağız'),@('/Projects.aspx','Kütüphane Otomasyonu'),@('/Skills.aspx','Entity Framework'),@('/Contact.aspx','__VIEWSTATE'),@('/Admin/Login.aspx','__VIEWSTATE'))) {
  $r = Invoke-WebRequest "$u$($s[0])" -UseBasicParsing
  $m = [Text.Encoding]::UTF8.GetString($r.RawContentStream.ToArray())
  if ($r.StatusCode -ne 200 -or [Net.WebUtility]::HtmlDecode($m) -notmatch $s[1]) { throw "SAYFA HATALI $($s[0])" }
  "sayfa tamam: $($s[0]) ($($m.Length))"
}
# yönetim girişi
$r = Invoke-WebRequest "$u/Admin/Login.aspx" -UseBasicParsing -SessionVariable o
$f = @{}
foreach ($i in $r.InputFields) { if ($i.name) { $f[$i.name] = [Net.WebUtility]::HtmlDecode([string]$i.value) } }
$k = @($f.Keys | ? { $_ -match 'user' }); $s = @($f.Keys | ? { $_ -match 'pass' }); "alanlar: $($f.Keys -join ', ')"
$f[$k[0]] = 'admin'; $f[$s[0]] = '123456'
$r = Invoke-WebRequest "$u/Admin/Login.aspx" -Method Post -Body $f -WebSession $o -UseBasicParsing
$r = Invoke-WebRequest "$u/Admin/Default.aspx" -WebSession $o -UseBasicParsing
if ($r.Content -match 'type="password"') { throw 'YONETIM GIRISI OLMADI' }
"yonetim girisi tamam"
if ($TamTest) { python -I "$PSScriptRoot\site_testi.py" $u yaz; if ($LASTEXITCODE) { throw 'SITE TESTI HATALI' } }
taskkill /T /F /PID $p.Id | Out-Null
Get-Process iisexpress -ErrorAction SilentlyContinue | Stop-Process -Force
Start-Sleep 2
"=== BASARILI ==="
