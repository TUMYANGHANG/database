# Build KumariCinemas (.NET Framework - use MSBuild, not dotnet build)
$msbuild = "C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\MSBuild\Current\Bin\MSBuild.exe"
if (-not (Test-Path $msbuild)) {
    $msbuild = "C:\Program Files\Microsoft Visual Studio\2022\Community\MSBuild\Current\Bin\MSBuild.exe"
}
if (-not (Test-Path $msbuild)) {
    Write-Error "MSBuild not found. Open the solution in Visual Studio and build (F5) instead."
    exit 1
}
& $msbuild "KumariCinemas.sln" /t:Build /p:Configuration=Debug
exit $LASTEXITCODE
