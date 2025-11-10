@echo off
setlocal enabledelayedexpansion
echo 正在查找 Godot 引擎...

for /r "C:\Users\lin\Documents\godothub\engine" %%f in (*.exe) do (
    set "filename=%%~nxf"
    echo !filename! | findstr /I "godot" >nul
    if !errorlevel! equ 0 (
        set "GODOT_BIN=%%f"
        goto :found
    )
)

:found
if "!GODOT_BIN!"=="" (
    echo 错误: 未找到 Godot 引擎
    pause
    exit /b 1
)

echo 使用 Godot: !GODOT_BIN!
echo.
echo 运行 Godot 工具类测试...
echo.

call addons\gdUnit4\runtest.cmd --godot_bin "!GODOT_BIN!" -a addons\lintool\tests\godot

echo.
echo 测试完成!
pause
