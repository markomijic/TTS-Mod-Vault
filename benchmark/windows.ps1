# Run from the package root. Build only a fresh disposable copy.
param([switch]$Search,[switch]$SharedRefresh)
$ErrorActionPreference='Stop'
$root=New-Item -ItemType Directory -Path (Join-Path ([IO.Path]::GetTempPath()) ("vault-aot-"+[guid]::NewGuid()))
Write-Output $root.FullName
Copy-Item lib,assets,pubspec.yaml,pubspec.lock,.metadata,.flutter-plugins-dependencies,l10n.yaml $root -Recurse
New-Item -ItemType Directory "$root/.dart_tool","$root/windows","$root/windows/flutter" | Out-Null
Copy-Item .dart_tool/package*.json "$root/.dart_tool"
Copy-Item windows/runner,windows/CMakeLists.txt "$root/windows" -Recurse
Copy-Item windows/flutter/* -Exclude ephemeral "$root/windows/flutter"
if ($Search) {
Copy-Item benchmark/search.dart "$root/lib/main.dart" -Force
} elseif ($SharedRefresh) {
Copy-Item benchmark/shared_refresh.dart "$root/lib/main.dart" -Force
} else {
Copy-Item benchmark/counters.dart "$root/lib"
$body=Get-Content benchmark/library_test.dart -Raw
$body=$body.Replace("import 'package:flutter_test/flutter_test.dart';","import 'package:flutter/widgets.dart';")
$body=$body.Replace("void main() {","Future<void> main() async { WidgetsFlutterBinding.ensureInitialized(); final out=File('samples.log'); try {")
$body=$body.Replace("test('synthetic loader', () async {","").Replace("print(","out.writeAsStringSync(")
$body=$body.Replace("out.writeAsStringSync(","emit(out,")
$body=$body.Replace('}, timeout: const Timeout(Duration(minutes: 40)));','} catch(e,s){emit(out,e.toString()+s.toString());exit(1);}exit(0);')
if(!$body.Contains("exit(0)") -or !$body.Contains("WidgetsFlutterBinding.ensureInitialized")){throw "Harness format changed"}
Set-Content "$root/lib/main.dart" ($body+"void emit(File out,String line)=>out.writeAsStringSync(line+String.fromCharCode(10),mode:FileMode.append);")
}
Push-Location $root
try {
flutter build windows --release --no-pub
if($LASTEXITCODE){throw "Build failed"}
$proc=Start-Process ./build/windows/x64/runner/Release/tts_mod_vault.exe -WorkingDirectory $root.FullName -WindowStyle Hidden -PassThru
if(!$proc.WaitForExit(600000) -or $proc.ExitCode -ne 0){throw "Inspect $root/samples.log"}
Get-Content samples.log
} finally {Pop-Location}
