$ErrorActionPreference = 'Stop'
# Featherweight 4.1.0, per machine (Program Files): it doesn't update itself there; choco upgrade does.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url64bit       = 'https://github.com/dreamtheater484/featherweight/releases/download/v4.1.0/Featherweight-4.1.0-Setup.exe'
  checksum64     = '2cb1c48941e3cf37cfec59fb0b85ee60c0f8822617fdb42c581dd51628b72ea5'
  checksumType64 = 'sha256'
  silentArgs     = '/VERYSILENT /ALLUSERS /SUPPRESSMSGBOXES /NORESTART /SP-'
  validExitCodes = @(0)
}
Install-ChocolateyPackage @packageArgs