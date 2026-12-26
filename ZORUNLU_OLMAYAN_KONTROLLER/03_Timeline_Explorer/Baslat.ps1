param([switch]$Kontrol)
$ErrorActionPreference='Stop'
$exe=Join-Path $PSScriptRoot 'bin\TimelineExplorer\TimelineExplorer.exe'
if ((Get-FileHash -LiteralPath $exe).Hash -ne 'f64ffa9a4e9f0eb2be486d0f8aee93adeb12d0912ee2f4846b03c0616e2e9fba') {throw 'Timeline Explorer dosyası değişmiş.'}
$sig=Get-AuthenticodeSignature -LiteralPath $exe
if ($sig.Status -ne 'Valid' -or $sig.SignerCertificate.GetNameInfo([Security.Cryptography.X509Certificates.X509NameType]::SimpleName,$false) -ne 'ZimTech LLC') {throw 'ZimTech imzası doğrulanamadı.'}
if (!(Test-Path "$env:ProgramFiles\dotnet\shared\Microsoft.WindowsDesktop.App\10.*")) {throw '.NET 10 Desktop Runtime x64 gerekli. REHBER.txt dosyasını okuyun.'}
if ($Kontrol) {Write-Host 'E03 doğrulandı'; exit 0}
Start-Process -FilePath $exe -WorkingDirectory (Split-Path -Parent $exe)
