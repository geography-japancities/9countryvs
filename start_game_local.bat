@echo off
chcp 65001 > nul
cd /d %~dp0
if not exist "%~dp0countries" (
  echo [エラー] countries フォルダが見つかりません。
  echo この bat と同じフォルダに、countries フォルダを含むゲーム一式を置いてください。
  echo.
  pause
  exit /b 1
)
if not exist "%~dp0index.html" (
  echo [エラー] index.html が見つかりません。
  echo この bat と同じフォルダに、ゲーム一式を置いてください。
  echo.
  pause
  exit /b 1
)
echo 15か国合体試作版（7,350ユニット）をローカルサーバーで開きます。
echo この窓はゲームを遊んでいる間、開いたままにしてください。
echo 終了するときは Ctrl+C を押すか、この窓を閉じてください。
echo.
echo ブラウザでゲーム画面が直接開きます。
echo （開かない場合は http://localhost:8000/index.html をブラウザで開いてください）
echo.
timeout /t 2 /nobreak > nul
start "" http://localhost:8000/index.html
echo.
py -m http.server 8000
if errorlevel 1 (
  echo.
  echo py コマンドで起動できませんでした。python コマンドで試します。
  python -m http.server 8000
)
echo.
echo ローカルサーバーが終了しました。
pause
