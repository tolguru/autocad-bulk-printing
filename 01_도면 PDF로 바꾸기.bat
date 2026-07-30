@echo off
chcp 65001 >nul

for /f "delims=" %%i in ('powershell -NoProfile -Command "Add-Type -AssemblyName System.Windows.Forms; $d = New-Object System.Windows.Forms.FolderBrowserDialog; $d.AutoUpgradeEnabled = $true; if ($d.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) { $d.SelectedPath }"') do set "FOLDER=%%i"

echo 선택한 폴더: "%FOLDER%"

set ACC="C:\Program Files\Autodesk\AutoCAD 2022\accoreconsole.exe"
if not exist "D:\PDF" mkdir "D:\PDF"
for %%f in ("%FOLDER%\*.dwg") do (
  echo 생성 중... 파일명: %%~nxf
  echo === %%~nxf >> "D:\PDF\log.txt"
  %ACC% /i "%%f" /s "C:\cad\plot.scr" >> "D:\PDF\log.txt" 2>&1
)

:: 윈도우 토스트 알림 실행
powershell -NoProfile -Command ^
    "[void][System.Reflection.Assembly]::LoadWithPartialName('System.Windows.Forms');" ^
    "$notify = New-Object System.Windows.Forms.NotifyIcon;" ^
    "$notify.Icon = [System.Drawing.SystemIcons]::Information;" ^
    "$notify.Visible = $true;" ^
    "$notify.ShowBalloonTip(5000, '🚨 종료 알림', 'PDF가 생성이 종료되었습니다.', [System.Windows.Forms.ToolTipIcon]::Info)"

:: 15회 동안 색상을 빠르게 교체하여 반짝이는 효과 연출
for /L %%I in (1,1,15) do (
    color 4F & powershell -c "[console]::beep(1000,100)" >nul
    color 2F & powershell -c "[console]::beep(1500,100)" >nul
    color 1F & powershell -c "[console]::beep(2000,100)" >nul
    color 0E & timeout /t 0 /nobreak >nul
)

:: 원래 콘솔 색상 복구 (검은 배경 / 흰 글씨)
color 0F
cls
echo PDF 생성이 종료되었습니다. 이어서 프린트로 출력을 시작해주세요.
pause