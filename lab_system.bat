@echo off
chcp 866 >nul
cd /d "%~dp0"

:menu
cls
echo ========================================
echo СИСТЕМА МОДЕЛИРОВАНИЯ ПРОЦЕССОВ РАЗРАБОТКИ ПО
echo ========================================
echo.
echo 1. Модуль выбора технологий
echo 2. Модуль инспекции кода
echo 3. Модуль сравнительного анализа
echo 4. Запустить все модули последовательно
echo 5. Выход
echo.
set "menu_choice="
set /p "menu_choice=Ваш выбор: "
if "%menu_choice%"=="1" call "%~dp0chapter1.bat"
if "%menu_choice%"=="2" call "%~dp0chapter2.bat"
if "%menu_choice%"=="3" call "%~dp0chapter3.bat"
if "%menu_choice%"=="4" goto run_all
if "%menu_choice%"=="5" exit /b 0
goto menu

:run_all
rem Очистка старых результатов
set "result_tech="
set "result_level="
set "result_winner="
call "%~dp0chapter1.bat"
call "%~dp0chapter2.bat"
call "%~dp0chapter3.bat"
cls

rem Запись отчета во временный файл
> report.tmp echo === Итоговый отчет системы ===
>> report.tmp echo Дата: %date% %time:~0,5%
>> report.tmp echo Вариант 2: выбор текстового редактора для команды
>> report.tmp echo.
>> report.tmp echo Модуль 1. Рекомендация по технологии: %result_tech%
>> report.tmp echo Модуль 2. Уровень ревьюера: %result_level%
>> report.tmp echo Модуль 3. Победитель сравнительного анализа: %result_winner%

rem Перевод отчета в UTF-8, чтобы русский текст читался в Блокноте и на GitHub
powershell -NoProfile -Command "[IO.File]::WriteAllText('report.txt',[IO.File]::ReadAllText('report.tmp',[Text.Encoding]::GetEncoding(866)),[Text.Encoding]::UTF8)"
if errorlevel 1 copy /y report.tmp report.txt >nul

type report.tmp
del report.tmp
echo.
echo Результаты сохранены в report.txt
pause
goto menu
