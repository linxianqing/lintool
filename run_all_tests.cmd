@echo off
REM Lintool 完整测试运行脚本
REM 运行所有测试(core + godot)

REM 如果未设置 GODOT_BIN,请在此处指定 Godot 路径
REM 例如: set GODOT_PATH=C:\Godot\Godot.exe
set GODOT_PATH=

if "%GODOT_BIN%"=="" (
    if "%GODOT_PATH%"=="" (
        echo 错误: 未设置 Godot 路径
        echo 请设置 GODOT_BIN 环境变量或在脚本中设置 GODOT_PATH
        echo.
        echo 示例:
        echo   set GODOT_BIN=C:\Godot\Godot.exe
        echo   或修改 run_all_tests.cmd 中的 GODOT_PATH 变量
        pause
        exit /b 1
    )
    set GODOT_BIN=%GODOT_PATH%
)

echo 使用 Godot: %GODOT_BIN%
echo.
echo ========================================
echo 运行 Lintool 所有测试...
echo ========================================
echo.

call addons\gdUnit4\runtest.cmd --godot_bin "%GODOT_BIN%" -a addons\lintool\tests

echo.
echo 测试完成!
pause
