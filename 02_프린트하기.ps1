$printerName = "RICOH IM C3010 PCL 6"
$pdfFolder = "D:\PDF"

# 1. Windows 기본 프린터로 전환
(Get-WmiObject -Class Win32_Printer -Filter "Name='$printerName'").SetDefaultPrinter() | Out-Null

$acroApp = New-Object -ComObject AcroExch.App
$acroApp.Show()

Get-ChildItem $pdfFolder -Filter *.pdf | ForEach-Object {
    $avDoc = New-Object -ComObject AcroExch.AVDoc
    if ($avDoc.Open($_.FullName, "")) {
        $pdDoc = $avDoc.GetPDDoc()
	$numPages = $pdDoc.GetNumPages()

	Write-Host "나눠서 출력 중...`n$($_.Name -join "`n")"

	# PrintPages(시작페이지, 끝페이지, PSLevel, BinaryOk, ShrinkToFit)
	# 0-based 페이지 번호. ShrinkToFit는 반드시 $false — 축척 보존
	$avDoc.PrintPages(0, $numPages - 1, 0, $true, $false)

	Start-Sleep -Seconds 3
	$avDoc.Close($true)
    }
}

$acroApp.Exit()

Write-Host 종료되었습니다. Enter를 입력해주세요.

Read-Host