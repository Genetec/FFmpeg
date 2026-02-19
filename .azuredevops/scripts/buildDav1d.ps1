param(
    [ValidateSet('x64','x86')]
    [string]$Arch = 'x64',
    [string]$OutputDir,
    [string]$Dav1dRepo,
    [string]$Dav1dLocalRepoPath,
    [string]$Dav1dVersion
)

# Resolve architecture-dependent variables
$buildDir = if ($Arch -eq 'x86') { "build32" } else { "build64" }
$vsArchFlag = $Arch

# Checkout latest dav1d version and create build output directory
if (-not (Test-Path $Dav1dLocalRepoPath)) { 
    git clone $Dav1dRepo $Dav1dLocalRepoPath
}
Set-Location $Dav1dLocalRepoPath
git checkout $Dav1dVersion

if (-not (Test-Path $buildDir)) { mkdir $buildDir}
Set-Location $buildDir

# Load Visual Studio Environment
$vsPath = & "C:\Program Files (x86)\Microsoft Visual Studio\Installer\vswhere.exe" `
    -latest -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 `
    -property installationPath
$vsDevCmd = Join-Path $vsPath "Common7\Tools\VsDevCmd.bat"
$cmdExe = "$env:ComSpec"
& $cmdExe /c """$vsDevCmd"" -arch=$vsArchFlag && set" |
    ForEach-Object {
        if ($_ -match '^([^=]+)=(.*)$') {
            Set-Item -Path "Env:$($matches[1])" -Value $matches[2]
        }
    }

# Build dav1d and rename lib for later FFMPEG build
meson setup .. --default-library=static --prefix $OutputDir --buildtype release --wipe 
ninja install

Move-Item -Path "$OutputDir\lib\libdav1d.a" -Destination "$OutputDir\lib\dav1d.lib" -Force