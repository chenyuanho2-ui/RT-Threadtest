@echo off
:: 设置编码为UTF-8，防止打印日志时中文乱码
chcp 65001 >nul
setlocal enabledelayedexpansion

echo ===================================================
echo   头文件加速脚本 (只加不删)
echo ===================================================

:: -------------------- 【核心过滤配置区】 --------------------
:: 在这里填写你想要【跳过】的文件夹或文件名（用英文空格隔开）
:: 强烈建议跳过 FreeRTOS 内核、标准库和 Middlewares 文件夹
set "SKIP_LIST=FreeRTOS Middlewares CMSIS stdio.h string.h"
:: -----------------------------------------------------------

echo 正在开始扫描当前目录及子目录...
echo.

:: 遍历当前目录及所有子目录下的 .h 和 .hpp 文件
for /r %%F in (*.h *.hpp) do (
    set "FILE_PATH=%%F"
    set "FILE_NAME=%%~nxF"
    set "NEED_SKIP=0"

    :: 检查当前文件的路径或文件名是否包含过滤列表中的关键词
    for %%A in (%SKIP_LIST%) do (
        echo !FILE_PATH! | findstr /i "%%A" >nul
        if !errorlevel! equ 0 (
            set "NEED_SKIP=1"
        )
    )

    if "!NEED_SKIP!"=="1" (
        echo [跳过安全库] !FILE_NAME!
    ) else (
        :: 读取文件的第一行，看看是不是已经加过了
        set "FIRST_LINE="
        set /p FIRST_LINE=<"%%F"
        
        if "!FIRST_LINE!"=="#pragma once" (
            echo [无需重复加] !FILE_NAME!
        ) else (
            echo [成功强插] !FILE_NAME!
            
            :: 创建一个临时文件，先写 #pragma once，再把原文件内容倒进去
            echo #pragma once>"%%F.tmp"
            type "%%F">>"%%F.tmp"
            
            :: 用临时文件覆盖原文件，并删除临时文件
            move /y "%%F.tmp" "%%F" >nul
        )
    )
)

echo.
echo ===================================================
echo   处理完成！
echo ===================================================
pause