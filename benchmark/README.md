# Reproduction on Windows

Run from the package root with the existing resolved package configuration, installed Flutter Windows toolchain and Python 3. No pub get or production entry point needed. Run one command at a time. Use a fresh output location for each run.

~~~powershell
./benchmark/windows.ps1 > release.log
flutter test --no-pub -r expanded benchmark/library_test.dart > debug.log
flutter test --no-pub -r expanded benchmark/media_test.dart > media.log
Get-Content release.log | Where-Object { $_ -like 'SAMPLE *' } | ForEach-Object { $_.Substring(7) } | Set-Content release.jsonl -Encoding utf8NoBOM
python benchmark/summary.py release.jsonl 16
~~~

Use PowerShell 7. Substitute the host logical processor count for 16. Repeat the extraction with debug.log. The tracked windows.jsonl is the Flutter test run. media.txt preserves the MEDIA rows in microseconds. The release script copies the package and Windows runner into a new temporary directory, substitutes a benchmark-only main there, builds and runs a hidden desktop host, then prints the samples. The script depends on the test wrapper text. Inspect after editing that wrapper. The first output line identifies the disposable build directory left for inspection. Fixtures and Hive boxes are removed in finally or teardown.

JSON arrays contain entry count, zero-based trial, mode, elapsed microseconds, before and after RSS bytes, cumulative max RSS bytes, nominal source bytes before title edit, extracted references, cumulative microsecond markers from loader diagnostics, pending cache updates, then Windows process deltas for CPU in 100 ns units, read and write operation counts, read and write transfer bytes. Windows counters use the resolved transitive ffi package. No dependencies were added. Keep diagnostic strings enabled. Missing markers invalidate the summary. Windows allocations and counters have no equivalent in this harness on other systems.
Run `flutter test --no-pub -r expanded benchmark/provider_test.dart` separately. The QUERY rows in query.txt contain size, trial, refresh microseconds and four query times in microseconds. release.jsonl and repeat.jsonl are separate launches of the same benchmark executable in different empty working directories.
