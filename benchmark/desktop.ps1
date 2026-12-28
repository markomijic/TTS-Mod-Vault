# Run from the repository root in an isolated profile build.
param([switch]$GridCosts)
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
    if ($GridCosts) {
        # Only instrument the disposable build. All 128 paths exist.
        function Set-ProfileExpression($file, $before, $after) {
            $code = Get-Content $file -Raw
            if ($code.Split([string[]]@($before), [StringSplitOptions]::None).Count -ne 2) {
                throw "Expected one occurrence of $before in $file"
            }
            $code.Replace($before, $after) | Set-Content $file
        }
        Set-ProfileExpression lib/src/settings/settings_state.dart 'showTitleOnCards: false,' 'showTitleOnCards: true,'
        Set-ProfileExpression lib/src/library/ui/grid/mods_grid_card.dart 'File(mod.imageFilePath!).existsSync()' "(skipCheck || File(mod.imageFilePath!).existsSync())"
        Set-ProfileExpression lib/src/backups/ui/grid/backups_grid_card.dart 'File(matchingModImagePath).existsSync()' "(skipCheck || File(matchingModImagePath).existsSync())"
        Set-ProfileExpression lib/src/shared/widgets/grid_card_style.dart 'child: BackdropFilter(' 'child: BackdropFilter(enabled: !skipBlur,'
        Set-ProfileExpression lib/main.dart 'final size = int.parse(parts.first);' 'final size = int.parse(parts.first); skipCheck = parts.last == "noCheck"; skipBlur = parts.last == "noBlur";'
        'bool skipCheck = false; bool skipBlur = false;' | Set-Content lib/grid_probe.dart
        foreach ($file in 'lib/main.dart','lib/src/library/ui/grid/mods_grid_card.dart','lib/src/backups/ui/grid/backups_grid_card.dart','lib/src/shared/widgets/grid_card_style.dart') {
            $code = Get-Content $file -Raw
            "import 'package:tts_mod_vault/grid_probe.dart';`n$code" | Set-Content $file
        }
    }
    flutter build windows --profile --no-pub
    if ($LASTEXITCODE) { throw "Build failed" }
    $scenarios = if ($GridCosts) {
        foreach ($variant in 'base','noCheck','noBlur') {
            foreach ($view in 'grid','backups') {
                "4220 $view covers $variant"
            }
        }
    } else {
        foreach ($size in 4220,50000) {
            foreach ($view in 'grid','list') {
                foreach ($images in 'blank','covers') { "$size $view $images" }
            }
        }
    }
    foreach ($scenario in $scenarios) {
        $scenario | Tee-Object -FilePath scenario
        $proc=Start-Process ./build/windows/x64/runner/Profile/tts_mod_vault.exe -WorkingDirectory $root.FullName -WindowStyle Hidden -PassThru
        if (!$proc.WaitForExit(90000) -or $proc.ExitCode -ne 0) {
            throw "Inspect $root/samples.log"
        }
    }
} finally {
    Pop-Location
}
