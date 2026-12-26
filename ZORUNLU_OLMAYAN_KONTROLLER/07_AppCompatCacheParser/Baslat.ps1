# CraftlimeNetwork / yerel araç başlatıcısı / Windows PowerShell 5.1
param([Parameter(Mandatory=$true)][ValidateRange(19,28)][int]$No,[switch]$Kontrol,[switch]$Hazirla)
$ErrorActionPreference='Stop'
$root=Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
function Check-File([string]$path,[string]$sha) {
    if (!(Test-Path -LiteralPath $path -PathType Leaf)) {throw "Eksik dosya: $path"}
    if ((Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash -ne $sha) {
        throw "SHA-256 eşleşmedi: $path. İçerik değişmiş veya üretici yeni sürüm yayımlamış olabilir. Başlatma durduruldu."
    }
}
function Select-LocalFile([string]$title,[string]$filter) {
    Add-Type -AssemblyName System.Windows.Forms
    $dlg=New-Object System.Windows.Forms.OpenFileDialog
    try {
        $dlg.Title=$title
        $dlg.Filter=$filter
        $dlg.RestoreDirectory=$true
        if ($dlg.ShowDialog() -ne 'OK') {return}
        if ($dlg.FileName -notmatch '^[A-Za-z]:\\') {throw 'Yerel dosya seçin.'}
        return $dlg.FileName
    } finally {$dlg.Dispose()}
}
function Get-Tool {
    if ($t.mode -eq 'direct') {
        foreach ($f in $t.files) {Check-File (Join-Path $folder $f.path) $f.sha}
        return (Join-Path $folder $t.exe)
    }
    $zip=Join-Path $folder $t.file
    if ($t.mode -eq 'web' -and !(Test-Path -LiteralPath $zip)) {
        if ($Kontrol) {Write-Host 'Henüz indirilmedi.';return}
        Write-Host "Microsoft indirmesi: $($t.url)"
        if ((Read-Host 'İndirilsin mi? [E/H]') -ne 'E') {return}
        $tmp=Join-Path $folder ([guid]::NewGuid().ToString('N')+'.part')
        try {
            [Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12
            $wc=New-Object Net.WebClient
            try {$wc.DownloadFile([uri]$t.url,$tmp)} finally {$wc.Dispose()}
            Check-File $tmp $t.sha
            [IO.File]::Move($tmp,$zip)
        } finally {if ([IO.File]::Exists($tmp)) {[IO.File]::Delete($tmp)}}
    }
    Check-File $zip $t.sha
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $dir=Join-Path $PSScriptRoot 'bin'
    if ($dir.Length + $t.longest + 10 -gt 247) {throw 'Yol uzun. Paketi C:\SS gibi kısa bir konuma çıkarın.'}
    if (!(Test-Path -LiteralPath $dir)) {
        if ($Kontrol) {Write-Host 'Arşiv doğrulandı. İlk açılışta hazırlanacak.';return}
        $stage=Join-Path $PSScriptRoot ("$No-"+[guid]::NewGuid().ToString('N').Substring(0,6))
        Write-Host 'Dosyalar hazırlanıyor...'
        [IO.Compression.ZipFile]::ExtractToDirectory($zip,$stage)
        [IO.Directory]::Move($stage,$dir)
    }
    $exe=Join-Path $dir $t.exe
    Check-File $exe $t.exeSha
    if ($t.mode -eq 'web') {
        $sig=Get-AuthenticodeSignature -LiteralPath $exe
        if ($sig.Status -ne 'Valid' -or $sig.SignerCertificate.GetNameInfo([Security.Cryptography.X509Certificates.X509NameType]::SimpleName,$false) -ne 'Microsoft Corporation') {
            throw "Microsoft imzası doğrulanamadı. Durum: $($sig.Status)"
        }
    } else {
        $z=[IO.Compression.ZipFile]::OpenRead($zip)
        $alg=[Security.Cryptography.SHA256]::Create()
        try {
            foreach ($m in $z.Entries) {
                if ($m.FullName -notmatch '\.(jar|exe|dll|jmod|ini|conf)$') {continue}
                $s=$m.Open()
                try {$h=[BitConverter]::ToString($alg.ComputeHash($s)).Replace('-','')} finally {$s.Dispose()}
                Check-File (Join-Path $dir $m.FullName) $h
            }
        } finally {$alg.Dispose();$z.Dispose()}
    }
    return $exe
}
function Get-Jdk {
    $dirs=@($env:JAVA_HOME)
    $jc=Get-Command javac.exe -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($jc) {$dirs+=(Split-Path -Parent (Split-Path -Parent $jc.Source))}
    foreach ($vendor in 'Java','Eclipse Adoptium','Microsoft','Amazon Corretto','Zulu') {
        $dirs+=@(Get-ChildItem -LiteralPath (Join-Path $env:ProgramFiles $vendor) -Directory -ErrorAction SilentlyContinue | Select-Object -ExpandProperty FullName)
    }
    $choices=foreach ($j in $dirs) {
        if (!$j -or !(Test-Path -LiteralPath "$j\bin\javaw.exe") -or !(Test-Path -LiteralPath "$j\bin\javac.exe") -or !(Test-Path -LiteralPath "$j\release")) {continue}
        $info=[IO.File]::ReadAllText("$j\release")
        if ($info -match 'JAVA_VERSION="(\d+)') {
            $v=[int]$Matches[1]
            if ($v -ge 17 -and $v -le 26 -and $info -match 'OS_ARCH="(x86_64|amd64)"') {
                [pscustomobject]@{dir=$j;rank=if ($v -eq 21){100}else{$v}}
            }
        }
    }
    return ($choices | Sort-Object rank -Descending | Select-Object -First 1).dir
}
try {
    $t=ConvertFrom-Json '{"id": 26, "name": "AppCompatCacheParser", "ver": "2026.11.0", "folder": "ZORUNLU_OLMAYAN_KONTROLLER/07_AppCompatCacheParser", "url": "https://download.ericzimmermanstools.com/net/AppCompatCacheParser.zip", "docs": "https://github.com/EricZimmerman/AppCompatCacheParser", "mode": "direct", "exe": "AppCompatCacheParser.exe", "exeSha": "42d17a59d6385b9b20b482fca80b3fa0ea5ba49678f3cb1c0ea36e1fd749e5db", "file": "AppCompatCacheParser.zip", "sha": "edd05745d3cb42d628a90ed6c04e2cfdf60df4fbf4ed749c07e6dc7039e647e1", "longest": 39, "files": [{"path": "AppCompatCacheParser.dll", "sha": "99dd6beb412af9cd513cdc8dfe65365275035aaf02576a3352aeab747ef9b124"}, {"path": "AppCompatCacheParser.exe", "sha": "42d17a59d6385b9b20b482fca80b3fa0ea5ba49678f3cb1c0ea36e1fd749e5db"}, {"path": "AppCompatCacheParser.runtimeconfig.json", "sha": "c230a317a54dd960bcbeb5f347f52e18dc665a26f7efda2159fced9a5ac7e097"}], "code": "E07"}'
    if ($No -ne $t.id) {throw 'Araç numarası uyuşmuyor.'}
    $folder=$PSScriptRoot
    Write-Host "CraftlimeNetwork / $($t.code) / $($t.name)"
    $exe=Get-Tool
    if (!$exe) {exit 0}
    if ($No -in 19,20) {
        $jdk=Get-Jdk
        if (!$jdk) {throw 'x64 JDK bulunamadı. JDK 21 önerilir. JAVA_HOME ve REHBER.txt dosyasını kontrol edin.'}
        Write-Host "JDK: $jdk"
    }
    if ($No -in 26,27) {
        $dotnet="$env:ProgramFiles\dotnet\dotnet.exe"
        if (!(Test-Path -LiteralPath $dotnet) -or !(& $dotnet --list-runtimes | Select-String '^Microsoft\.NETCore\.App 10\.')) {
            throw '.NET 10 x64 çalışma zamanı gerekli. REHBER.txt dosyasına bakın.'
        }
    }
    if ($Kontrol -or $Hazirla) {Write-Host 'Doğrulandı. Araç çalıştırılmadı.';exit 0}
    $wd=Split-Path -Parent $exe
    if ($No -eq 19) {Start-Process -FilePath $exe -WorkingDirectory $wd -ArgumentList ('--jdkhome "'+$jdk+'"');exit 0}
    if ($No -eq 20) {Start-Process -FilePath $exe -WorkingDirectory $wd -ArgumentList ('-vm "'+$jdk+'\bin\javaw.exe"');exit 0}
    if ($No -eq 23) {
        $pick=Select-LocalFile 'İmzası incelenecek tek dosya' 'Program veya sürücü|*.exe;*.dll;*.sys|Tüm dosyalar|*.*'
        if (!$pick) {exit 0}
        & $exe -a -h -i $pick
        if ($LASTEXITCODE -ne 0) {throw "Sigcheck çıkış kodu: $LASTEXITCODE"}
        [void](Read-Host 'Kapatmak için Enter');exit 0
    }
    if ($No -in 26,27) {
        $opt=@()
        if ($No -eq 26) {
            $choice=Read-Host '1 = izinli SYSTEM dosyası, 2 = bu bilgisayarın canlı ShimCache kaydı, Enter = iptal'
            if ($choice -eq '1') {
                $pick=Select-LocalFile 'İzinli SYSTEM kopyası' 'SYSTEM dosyası|SYSTEM;SYSTEM.*;*.hiv;*.hve|Tüm dosyalar|*.*'
                if (!$pick) {exit 0}
                $opt=@('-f',$pick)
            } elseif ($choice -ne '2') {exit 0}
        } else {
            $pick=Select-LocalFile 'Tek Jump List dosyası' 'Jump List|*.automaticDestinations-ms;*.customDestinations-ms'
            if (!$pick) {exit 0}
            $opt=@('-f',$pick)
        }
        $out=Join-Path $root ('Cikti\'+$t.code+'_'+(Get-Date -Format 'yyyyMMdd_HHmmss')+'_'+[guid]::NewGuid().ToString('N').Substring(0,6))
        [void][IO.Directory]::CreateDirectory($out)
        & $exe @opt --csv $out --co false
        if ($LASTEXITCODE -ne 0) {throw "Rapor doğrulanamadı. Çıkış kodu: $LASTEXITCODE"}
        $csv=@(Get-ChildItem -LiteralPath $out -Filter '*.csv' -File | Where-Object Length -gt 0)
        if (!$csv.Count) {throw "Dolu CSV oluşmadı. Bu sonuç temiz anlamına gelmez. Dizin: $out"}
        Write-Host "CSV çıktı dizini: $out"
        [void](Read-Host 'Kapatmak için Enter');exit 0
    }
    if ($No -eq 24) {
        Write-Host 'Process Monitor açılır açılmaz kayıt yapabilir. Önce kapsamı ve izni doğrulayın. Ctrl+E ile kaydı durdurun.'
        if ((Read-Host 'Açılsın mı? [E/H]') -ne 'E') {exit 0}
    }
    Start-Process -FilePath $exe -WorkingDirectory $wd
} catch {
    Write-Host ("HATA: "+$_.Exception.Message) -ForegroundColor Red
    exit 1
}
