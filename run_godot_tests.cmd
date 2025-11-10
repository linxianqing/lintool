@echo off
REM Lintool Godot 工具类测试运行脚本
REM 使用方法: 
REM   1. 设置 GODOT_BIN 环境变量指向 Godot 可执行文件
REM   2. 或者直接修改此文件中的 GODOT_PATH 变量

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
        echo   或修改 run_godot_tests.cmd 中的 GODOT_PATH 变量
        pause
        exit /b 1
    )
    set GODOT_BIN=%GODOT_PATH%
)

echo 使用 Godot: %GODOT_BIN%
echo.
echo 运行 Lintool Godot 工具类测试...
echo.

call addons\gdUnit4\runtest.cmd --godot_bin "%GODOT_BIN%" -a addons\lintool\tests\godot

echo.
echo 测试完成!
pause
