param(
    [ValidateSet('x64','x86')]
    [string]$Arch = 'x64',
    [string]$GenetecFfmpegForkLocalRepoPath,
    [string]$OutputDir
)

function ConvertWindowsToUnixFullPath {
    param (
        $fullPath
    )
    return '/' + $fullPath.Substring(0,1).ToLower() + $fullPath.Substring(2) -replace '\\','/'
}

# Resolve architecture-dependent variables
$buildDir = if ($Arch -eq 'x86') { "build32" } else { "build64" }
$configureArchFlag = if ($Arch -eq 'x86') { $Arch } else { "x86_64" }
$configureOsFlag = if ($Arch -eq 'win32') { $Arch } else { "win64" }

# Checkout current release branch
Set-Location $GenetecFfmpegForkLocalRepoPath

# Load Visual Studio Environment
$vsPath = & "C:\Program Files (x86)\Microsoft Visual Studio\Installer\vswhere.exe" `
    -latest -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 `
    -property installationPath
$vsDevCmd = Join-Path $vsPath "Common7\Tools\VsDevCmd.bat"

$cmdExe = "$env:ComSpec"
& $cmdExe /c """$vsDevCmd"" -arch=$Arch && set" |
    ForEach-Object {
        if ($_ -match '^([^=]+)=(.*)$') {
            Set-Item -Path "Env:$($matches[1])" -Value $matches[2]
        }
    }

# Install msys2 dependencies for making FFMPEG and create output directory
$env:MSYS2_PATH_TYPE="inherit"
& bash -lc 'pacman -S --noconfirm --needed make pkgconf diffutils'

New-Item -ItemType Directory -Path $OutputDir -Force

# Convert ffmpeg windows-style full paths to unix-style paths
$unixFfmpegPath = ConvertWindowsToUnixFullPath -fullPath $GenetecFfmpegForkLocalRepoPath
$unixOutputPath = ConvertWindowsToUnixFullPath -fullPath $OutputDir

# Run configure and make command to create FFMPEG binaries
$cmds = @"
    cd $unixFfmpegPath
                    
    export PKG_CONFIG_PATH=/c/tools/$buildDir/lib/pkgconfig

    make clean

    ./configure \
    --toolchain=msvc \
    --target-os=$configureOsFlag \
    --arch=$configureArchFlag \
    --enable-shared \
    --disable-static \
    --prefix=$unixOutputPath \
    --enable-libdav1d \
    --extra-ldflags="/SOURCELINK:sourcelink.json" \
    --disable-mediafoundation \
    --extra-cflags="-MD"

    make -j"$(nproc)" install
"@
& bash -lc "$cmds"

# Copy .pdb files to output directory
Get-ChildItem -Recurse -Include *.pdb | ForEach-Object {
    if ($_.Name -like "*_g.pdb") { return } # acts like continue
    if ($_.Name -match "^.*\.pdb$") {
        Copy-Item -Path $_.FullName -Destination $OutputDir -Force -ErrorAction Stop
    }
}