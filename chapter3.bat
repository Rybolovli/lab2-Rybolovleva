@echo off
chcp 866 >nul
cd /d "%~dp0"
cls

echo === Модуль 3: сравнение редакторов методом взвешенной суммы ===
echo.

:weights
echo Назначьте веса критериям (целые числа, сумма должна быть 100).
call :ask_weight w1 "Скорость работы"
call :ask_weight w2 "Наличие плагинов"
call :ask_weight w3 "Стоимость лицензии"
set /a total_weight=w1+w2+w3
if %total_weight%==100 goto scores
echo Ошибка: сумма весов равна %total_weight%, а нужно 100. Повторите ввод.
echo.
goto weights

:scores
echo.
echo Оцените редакторы от 1 до 5 (для стоимости: 5 - самый выгодный).
echo --- Sublime Text ---
call :ask_score s_1 "Скорость работы"
call :ask_score s_2 "Наличие плагинов"
call :ask_score s_3 "Стоимость лицензии"
echo --- Atom ---
call :ask_score a_1 "Скорость работы"
call :ask_score a_2 "Наличие плагинов"
call :ask_score a_3 "Стоимость лицензии"
echo --- Notepad++ ---
call :ask_score n_1 "Скорость работы"
call :ask_score n_2 "Наличие плагинов"
call :ask_score n_3 "Стоимость лицензии"

rem Формула взвешенной суммы: S = W1*X1 + W2*X2 + W3*X3
set /a score_s=s_1*w1+s_2*w2+s_3*w3
set /a score_a=a_1*w1+a_2*w2+a_3*w3
set /a score_n=n_1*w1+n_2*w2+n_3*w3

rem Выравнивание весов по ширине колонки
set "p1=  %w1%"
set "p2=  %w2%"
set "p3=  %w3%"
set "p1=%p1:~-3%"
set "p2=%p2:~-3%"
set "p3=%p3:~-3%"

echo.
echo === Матрица решений ===
echo Критерий   ^| Вес ^| Sublime ^| Atom ^| Notepad++
echo -----------+-----+---------+------+----------
echo Скорость   ^| %p1% ^|    %s_1%    ^|  %a_1%   ^|     %n_1%
echo Плагины    ^| %p2% ^|    %s_2%    ^|  %a_2%   ^|     %n_2%
echo Стоимость  ^| %p3% ^|    %s_3%    ^|  %a_3%   ^|     %n_3%
echo -----------+-----+---------+------+----------
echo ИТОГО      ^|     ^|   %score_s%   ^| %score_a%  ^|    %score_n%
echo.

rem Поиск максимального балла
set /a max_score=score_s
if %score_a% gtr %max_score% set /a max_score=score_a
if %score_n% gtr %max_score% set /a max_score=score_n

rem Список всех, кто набрал максимум (учитывается ничья)
set "result_winner="
if %score_s%==%max_score% set "result_winner=Sublime Text"
if not %score_a%==%max_score% goto check_n
if defined result_winner set "result_winner=%result_winner%, Atom"
if not defined result_winner set "result_winner=Atom"
:check_n
if not %score_n%==%max_score% goto show_winner
if defined result_winner set "result_winner=%result_winner%, Notepad++"
if not defined result_winner set "result_winner=Notepad++"
:show_winner
echo Победитель: %result_winner% (баллы: %max_score%)
echo Если названо несколько редакторов, у них ничья.
echo.
pause
exit /b 0

rem Ввод веса с проверкой: целое число от 0 до 100
:ask_weight
set "val="
set /p "val=Вес критерия %~2: "
if not defined val goto weight_error
for /f "delims=0123456789" %%a in ("%val%") do goto weight_error
if not "%val:~3%"=="" goto weight_error
if not "%val%"=="0" if "%val:~0,1%"=="0" goto weight_error
if %val% gtr 100 goto weight_error
set /a %1=val
exit /b 0
:weight_error
echo Введите целое число от 0 до 100.
goto ask_weight

rem Ввод оценки от 1 до 5
:ask_score
choice /c 12345 /n /m "  %~2 (1-5): "
set /a %1=%errorlevel%
exit /b 0
