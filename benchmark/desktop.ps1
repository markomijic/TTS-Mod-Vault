# Run from the repository root in an isolated profile build.
$ErrorActionPreference='Stop'
$root=New-Item -ItemType Directory -Path (Join-Path ([IO.Path]::GetTempPath()) ("vault-ui-"+[guid]::NewGuid()))
Write-Output $root.FullName
Copy-Item lib,assets,pubspec.yaml,pubspec.lock,.metadata,.flutter-plugins-dependencies,l10n.yaml $root -Recurse
New-Item -ItemType Directory "$root/.dart_tool","$root/windows","$root/windows/flutter","$root/covers" | Out-Null
Copy-Item .dart_tool/package*.json "$root/.dart_tool"
Copy-Item windows/runner,windows/CMakeLists.txt "$root/windows" -Recurse
Copy-Item windows/flutter/* -Exclude ephemeral "$root/windows/flutter"
Copy-Item benchmark/search.dart "$root/lib"
Copy-Item benchmark/desktop.dart "$root/lib/main.dart" -Force
$runner="$root/windows/runner/flutter_window.cpp"
$source=Get-Content $runner -Raw
if (!$source.Contains('this->Show();')) { throw 'Check Windows runner visibility before profiling' }
$source.Replace('this->Show();','') | Set-Content $runner
Push-Location $root
try {
    1..127 | ForEach-Object {
        New-Item -ItemType HardLink -Path "covers/$_.png" -Target "assets/icon/tts_mod_vault_icon.png" | Out-Null
    }
    Copy-Item assets/icon/tts_mod_vault_icon.png covers/0.png
    flutter build windows --profile --no-pub
    if ($LASTEXITCODE) { throw "Build failed" }
    foreach ($size in 4220,50000) {
        foreach ($view in 'grid','list') {
            foreach ($images in 'blank','covers') {
                "$size $view $images" | Tee-Object -FilePath scenario
                $proc=Start-Process ./build/windows/x64/runner/Profile/tts_mod_vault.exe -WorkingDirectory $root.FullName -WindowStyle Hidden -PassThru
                if (!$proc.WaitForExit(90000) -or $proc.ExitCode -ne 0) {
                    throw "Inspect $root/samples.log"
                }
            }
        }
    }
} finally {
    Pop-Location
}
