chcp 65001 | Out-Null

$sumatra = "C:\Users\user\AppData\Local\SumatraPDF\SumatraPDF.exe"
$printer = "RICOH IM C3010 PCL 6"     # 정확한 이름은 Get-Printer | Select Name

$files = Get-ChildItem "D:\PDF\*.pdf" |
  Sort-Object { [regex]::Replace($_.Name, '\d+', { $args[0].Value.PadLeft(10,'0') }) }

# 스풀러 부담 줄이려면 20개씩 나눠서
for ($i = 0; $i -lt $files.Count; $i += 20) {
  $chunk = $files[$i..([Math]::Min($i+19, $files.Count-1))]
  Write-Host "나눠서 출력 중...`n$($chunk.Name -join "`n")"
  & $sumatra -print-to $printer -print-settings "paper=A3,fit,monochrome" -silent $chunk.FullName
  if ($LASTEXITCODE -ne 0) { Write-Warning "실패 구간: $($i+1)~" }
  Start-Sleep -Seconds 3
}

Write-Host 종료되었습니다. Enter를 입력해주세요.

Read-Host