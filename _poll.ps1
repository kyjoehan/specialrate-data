$ErrorActionPreference='Continue'
$u='https://kyjoehan.github.io/specialrate-data/specialrate_aggregates_v1.csv'
$want='e8eaa511f96d7bed1416efdafd864bc94b76b3255fbf2970ce0a498c93dc8e03'
for ($i=1; $i -le 10; $i++) {
  Start-Sleep -Seconds 12
  $o = Join-Path $env:TEMP ('p' + $i + '.csv')
  $w = curl.exe -sS -o $o -w '%{http_code} %{size_download}' ($u + '?v=' + $i) 2>&1
  $s = ''
  if (Test-Path $o) { $s = (Get-FileHash $o -Algorithm SHA256).Hash.ToLower() }
  Write-Output ('try ' + $i + ': ' + ($w -join ' ') + ' sha=' + $s.Substring(0,[Math]::Min(16,$s.Length)))
  if ($s -eq $want) { Write-Output 'MATCH'; break }
}
Write-Output '--- url refs ---'
Set-Location 'D:\SpecialRate\_outreach'
Get-ChildItem -Recurse -File | Where-Object { $_.Extension -in '.md','.html','.json','.cff' } | ForEach-Object {
  $c = Get-Content $_.FullName -Raw -Encoding UTF8
  if ($c -match 'specialrate\.github\.io') { Write-Output $_.FullName.Replace('D:\SpecialRate\_outreach\','') }
}