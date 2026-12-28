# Sitenin çalışması için gereken programları bulur, eksik olanları Microsoft'un
# sitesinden indirip kurar. Kurulu olanlara dokunmaz, tekrar çalıştırmak zararsızdır.
# -Kur anahtarını elle verme: yönetici izni alınınca script kendini bununla açar.
param([switch]$Kur, [switch]$DiskAyari, [string]$Kayit)
[Console]::OutputEncoding = [Text.Encoding]::UTF8
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

function NetVar {
    $r = (Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\NET Framework Setup\NDP\v4\Full' -ErrorAction SilentlyContinue).Release
    return ($r -ge 528040)   # 528040 = .NET Framework 4.8
}
function VcVar {
    # LocalDB bu üç dosya olmadan açılmaz, kendi kurulumu da bunları getirmez
    foreach ($d in 'vcruntime140.dll', 'vcruntime140_1.dll', 'msvcp140.dll') {
        if (-not (Test-Path "$env:SystemRoot\System32\$d")) { return $false }
    }
    return $true
}
function LocalDbVar {
    return [bool](Get-ChildItem 'HKLM:\SOFTWARE\Microsoft\Microsoft SQL Server Local DB\Installed Versions' -ErrorAction SilentlyContinue)
}
function IisVar { return (Test-Path "$env:ProgramFiles\IIS Express\iisexpress.exe") }

# Kurulum sırası önemli: LocalDB, Visual C++ dosyalarına ihtiyaç duyar.
$programlar = @(
    @{ Ad = '.NET Framework 4.8'; Boyut = '116 MB'; Var = { NetVar }; Dosya = 'ndp48.exe'; Secenek = '/q /norestart'
       Adres = 'https://go.microsoft.com/fwlink/?linkid=2088631' }
    @{ Ad = 'Visual C++ çalışma dosyaları'; Boyut = '25 MB'; Var = { VcVar }; Dosya = 'vc_redist.x64.exe'; Secenek = '/install /quiet /norestart'
       Adres = 'https://aka.ms/vs/17/release/vc_redist.x64.exe' }
    @{ Ad = 'SQL Server LocalDB'; Boyut = '61 MB'; Var = { LocalDbVar }; Dosya = 'SqlLocalDB.msi'; Secenek = 'IACCEPTSQLLOCALDBLICENSETERMS=YES'
       Adres = 'https://download.microsoft.com/download/3/8/d/38de7036-2433-4207-8eae-06e247e17b25/SqlLocalDB.msi' }
    @{ Ad = 'IIS Express 10'; Boyut = '12 MB'; Var = { IisVar }; Dosya = 'iisexpress.msi'; Secenek = ''
       Adres = 'https://download.microsoft.com/download/C/E/8/CE8D18F5-D4C0-45B5-B531-ADECD637A1AA/iisexpress_amd64_en-US.msi' }
)

# SQL Server, 4 KB'tan büyük sektör bildiren disklerde açılmaz (bazı yeni NVMe diskler + Windows 11).
$diskAnahtar = 'HKLM:\SYSTEM\CurrentControlSet\Services\stornvme\Parameters\Device'
function DiskSektoru {
    $bilgi = (fsutil fsinfo sectorinfo $env:USERPROFILE.Substring(0, 2) 2>$null) -join "`n"
    $en = 0
    foreach ($m in [regex]::Matches($bilgi, 'PhysicalBytesPerSectorFor(?:Atomicity|Performance)\s*:\s*(\d+)')) {
        $en = [Math]::Max($en, [int]$m.Groups[1].Value)
    }
    return $en
}
function DiskAyariVar {
    return [bool](Get-ItemProperty $diskAnahtar -Name ForcedPhysicalSectorSizeInBytes -ErrorAction SilentlyContinue)
}

function Dur($satirlar) {
    Write-Host ''
    Write-Host "  $($satirlar[0])" -ForegroundColor Red
    $satirlar | Select-Object -Skip 1 | ForEach-Object { Write-Host "  $_" }
    exit 1
}

# ---------------------------------------------------------------- kuran kısım (yönetici)
function Indir($adres, $hedef) {
    for ($i = 1; $i -le 3; $i++) {
        try { (New-Object Net.WebClient).DownloadFile($adres, $hedef); return }
        catch {
            if ($i -eq 3) { throw "İndirilemedi. İnternet bağlantısını kontrol et. ($($_.Exception.GetBaseException().Message))" }
            Start-Sleep -Seconds 5
        }
    }
}

function EksikleriKur {
    $gecici = Join-Path $env:TEMP ('YagizGulsen_' + [Guid]::NewGuid().ToString('N'))
    [void](New-Item -ItemType Directory $gecici)
    try {
        foreach ($p in $programlar) {
            if (& $p.Var) { continue }
            Write-Host "  $($p.Ad) indiriliyor ($($p.Boyut))..."
            $dosya = Join-Path $gecici $p.Dosya
            Indir $p.Adres $dosya

            # Yalnız Microsoft imzalı dosya çalıştırılır
            $imza = Get-AuthenticodeSignature $dosya
            if ($imza.Status -ne 'Valid' -or $imza.SignerCertificate.Subject -notmatch 'O=Microsoft Corporation') {
                throw "$($p.Ad): inen dosyanın Microsoft imzası doğrulanamadı, çalıştırılmadı."
            }

            Write-Host "  $($p.Ad) kuruluyor..."
            for ($i = 1; $i -le 20; $i++) {
                if ($p.Dosya -like '*.msi') { $s = Start-Process msiexec.exe "/i `"$dosya`" /qn /norestart $($p.Secenek)" -Wait -PassThru }
                else { $s = Start-Process $dosya $p.Secenek -Wait -PassThru }
                if ($s.ExitCode -ne 1618) { break }
                Write-Host '    Windows şu an başka bir kurulum yapıyor, bekleniyor...' -ForegroundColor DarkGray
                Start-Sleep -Seconds 30
            }
            # 3010 / 1641: kuruldu, yeniden başlatma istiyor.  1638: daha yenisi zaten kurulu.
            if ($s.ExitCode -notin 0, 3010, 1641, 1638) { throw "$($p.Ad) kurulamadı (hata kodu $($s.ExitCode))." }
            if ($p.Dosya -eq 'ndp48.exe' -and $s.ExitCode -in 3010, 1641) { return 3010 }
            if (-not (& $p.Var)) { throw "$($p.Ad) kuruldu denildi ama bulunamadı." }
            Write-Host "  $($p.Ad) tamam." -ForegroundColor Green
        }
        if ($DiskAyari) {
            if (-not (Test-Path $diskAnahtar)) { [void](New-Item $diskAnahtar -Force) }
            [void](New-ItemProperty $diskAnahtar -Name ForcedPhysicalSectorSizeInBytes -PropertyType MultiString -Value '* 4095' -Force)
            return 3010
        }
        return 0
    }
    finally { Remove-Item $gecici -Recurse -Force -ErrorAction SilentlyContinue }
}

if ($Kur) {
    Write-Host ''
    try { $kod = EksikleriKur }
    catch {
        Write-Host "  $($_.Exception.Message)" -ForegroundColor Red
        if ($Kayit) { [IO.File]::WriteAllText($Kayit, $_.Exception.Message) }
        $kod = 1
    }
    exit $kod
}

# ---------------------------------------------------------------- denetleyen kısım
Write-Host ''
Write-Host '  YagizGulsen - gerekli programlar' -ForegroundColor Cyan
Write-Host ''

if (-not [Environment]::Is64BitOperatingSystem) { Dur @('Bu bilgisayarda 32 bit Windows var.', 'SQL Server LocalDB yalnız 64 bit Windows''ta çalışır.') }

$eksik = @()
foreach ($p in $programlar) {
    if (& $p.Var) { Write-Host "  [var]   $($p.Ad)" -ForegroundColor Green }
    else { Write-Host "  [eksik] $($p.Ad)" -ForegroundColor Yellow; $eksik += $p.Ad }
}

$diskIste = $false
$sektor = DiskSektoru
if ($sektor -gt 4096) {
    if (DiskAyariVar) { Dur @('Disk ayarı yapılmış ama henüz geçerli değil.', 'Bilgisayarı yeniden başlat, sonra bu dosyayı yeniden çalıştır.') }
    Write-Host ''
    Write-Host "  Bu bilgisayarın diski $sektor baytlık sektör kullanıyor. SQL Server en çok 4096 ile çalışır." -ForegroundColor Yellow
    Write-Host '  Çözüm, Microsoft''un önerdiği Windows ayarı (ForcedPhysicalSectorSizeInBytes). Dosyalarına dokunmaz,'
    Write-Host '  ama bütün NVMe diskler için geçerlidir ve bilgisayarın yeniden başlatılmasını ister.'
    if ([string](Read-Host '  Ayar yapılsın mı? (E/H)') -notmatch '^\s*[eEyY]') { Dur @('Ayar yapılmadı. SQL Server bu diskte açılamaz.') }
    $diskIste = $true
}

if (-not $eksik -and -not $diskIste) { exit 0 }

Write-Host ''
Write-Host '  Eksikler Microsoft''un sitesinden indirilip kurulacak. Birkaç dakika sürebilir.'
$kayitDosyasi = Join-Path $env:TEMP 'YagizGulsen_kurulum.txt'
Remove-Item $kayitDosyasi -ErrorAction SilentlyContinue
$secenek = "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`" -Kur -Kayit `"$kayitDosyasi`""
if ($diskIste) { $secenek += ' -DiskAyari' }

$yonetici = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if ($yonetici) { $s = Start-Process powershell.exe $secenek -NoNewWindow -Wait -PassThru }
else {
    Write-Host '  Windows izin isteyecek: "Evet" de. Kurulum ayrı bir pencerede ilerler.' -ForegroundColor Yellow
    try { $s = Start-Process powershell.exe $secenek -Verb RunAs -Wait -PassThru -ErrorAction Stop }
    catch { Dur @('Yönetici izni verilmedi, programlar kurulamadı.', 'Dosyayı yeniden çalıştır ve izin penceresinde "Evet" de.') }
}

if ($s.ExitCode -eq 3010) {
    Write-Host ''
    Write-Host '  Bilgisayarın yeniden başlatılması gerekiyor.' -ForegroundColor Yellow
    Write-Host '  Yeniden başlat, sonra KUR_VE_CALISTIR.bat dosyasına bir kez daha çift tıkla; kaldığı yerden devam eder.'
    exit 1
}
if ($s.ExitCode -ne 0) {
    $neden = if (Test-Path $kayitDosyasi) { [IO.File]::ReadAllText($kayitDosyasi) } else { "Hata kodu: $($s.ExitCode)" }
    Dur @('Programlar kurulamadı.', $neden)
}
foreach ($p in $programlar) { if (-not (& $p.Var)) { Dur @("$($p.Ad) hâlâ bulunamıyor.", 'Bilgisayarı yeniden başlatıp yeniden dene.') } }

Write-Host ''
Write-Host '  TAMAM. Gerekli programların hepsi kurulu.' -ForegroundColor Green
exit 0
