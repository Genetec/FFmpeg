param(
    [ValidateSet('x64','x86')]
    [string]$Arch = 'x64',
    [string]$OutputDir,
    [string]$OpusRepo,
    [string]$OpusLocalRepoPath,
    [string]$OpusVersionTag
)

# Resolve architecture-dependent variables
$buildDir = if ($Arch -eq 'x86') { "build32" } else { "build64" }
$vsArchFlag = $Arch

# Checkout latest opus version and create build output directory
if (-not (Test-Path $OpusLocalRepoPath)) { 
    git clone $OpusRepo $OpusLocalRepoPath
}
Set-Location $OpusLocalRepoPath
git checkout $OpusVersionTag

if (-not (Test-Path $buildDir)) { mkdir $buildDir}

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

# autogen will download the missing DNN models
./autogen.bat

# Build opus and rename lib for later FFMPEG build
meson setup $buildDir --default-library=static --prefix $OutputDir --buildtype release --wipe 
meson install -C $buildDir

Move-Item -Path "$OutputDir\lib\libopus.a" -Destination "$OutputDir\lib\opus.lib" -Force