@echo off
chcp 866 >nul
cd /d "%~dp0"
cls

rem Начальные баллы кандидатов
set /a score_sublime=0
set /a score_atom=0
set /a score_notepadpp=0

echo === Модуль 1: выбор текстового редактора для команды ===
echo Команда: 8 разработчиков, бюджет ограничен.
echo.

echo Вопрос 1. Какой масштаб проекта?
echo   1. Маленький (скрипты, небольшие сайты)
echo   2. Средний
echo   3. Большой (много файлов и модулей)
choice /c 123 /n /m "Ваш ответ (1-3): "
rem errorlevel проверяется от большего к меньшему
if errorlevel 3 goto q1_3
if errorlevel 2 goto q1_2
set /a profile_scale=1
set /a score_notepadpp+=10
goto q2
:q1_2
set /a profile_scale=2
set /a score_sublime+=5
set /a score_atom+=5
goto q2
:q1_3
set /a profile_scale=3
set /a score_sublime+=15

:q2
echo.
echo Вопрос 2. Какой бюджет на редактор для 8 человек?
echo   1. Денег нет, только бесплатные программы
echo   2. Ограниченный
echo   3. Можно купить 8 лицензий
choice /c 123 /n /m "Ваш ответ (1-3): "
if errorlevel 3 goto q2_3
if errorlevel 2 goto q2_2
set /a profile_budget=1
set /a score_notepadpp+=20
set /a score_atom+=10
goto q3
:q2_2
set /a profile_budget=2
set /a score_notepadpp+=10
set /a score_sublime+=5
goto q3
:q2_3
set /a profile_budget=3
set /a score_sublime+=15

:q3
echo.
echo Вопрос 3. Какие сроки у проекта?
echo   1. Сжатые, начинать нужно сразу
echo   2. Обычные
echo   3. Есть время на настройку редактора
choice /c 123 /n /m "Ваш ответ (1-3): "
if errorlevel 3 goto q3_3
if errorlevel 2 goto q3_2
set /a profile_time=1
set /a score_notepadpp+=10
goto q4
:q3_2
set /a profile_time=2
set /a score_sublime+=5
set /a score_notepadpp+=5
goto q4
:q3_3
set /a profile_time=3
set /a score_atom+=10
set /a score_sublime+=5

:q4
echo.
echo Вопрос 4. Какая квалификация команды?
echo   1. В основном новички
echo   2. Средняя
echo   3. Опытные разработчики
choice /c 123 /n /m "Ваш ответ (1-3): "
if errorlevel 3 goto q4_3
if errorlevel 2 goto q4_2
set /a profile_skill=1
set /a score_notepadpp+=10
goto q5
:q4_2
set /a profile_skill=2
set /a score_sublime+=5
set /a score_atom+=5
goto q5
:q4_3
set /a profile_skill=3
set /a score_sublime+=10
set /a score_atom+=5

:q5
echo.
echo Вопрос 5. Нужно ли много плагинов?
echo   1. Нет, хватит базовых функций
echo   2. Да, нужны разные расширения
choice /c 12 /n /m "Ваш ответ (1-2): "
if errorlevel 2 goto q5_2
set /a profile_plugins=1
set /a score_notepadpp+=10
goto q6
:q5_2
set /a profile_plugins=2
set /a score_sublime+=10
set /a score_atom+=10

:q6
echo.
echo Вопрос 6. Придется ли открывать большие файлы?
echo   1. Да
echo   2. Нет
choice /c 12 /n /m "Ваш ответ (1-2): "
if errorlevel 2 goto q6_2
set /a profile_files=2
set /a score_sublime+=15
set /a score_notepadpp+=5
goto q7
:q6_2
set /a profile_files=1
set /a score_atom+=5
set /a score_notepadpp+=5

:q7
echo.
echo Вопрос 7. Какие операционные системы в команде?
echo   1. Только Windows
echo   2. Разные (Windows, Linux, macOS)
choice /c 12 /n /m "Ваш ответ (1-2): "
if errorlevel 2 goto q7_2
set /a profile_os=1
set /a score_notepadpp+=10
goto result
:q7_2
set /a profile_os=2
set /a score_sublime+=15
set /a score_atom+=10

:result
rem Штраф: Atom не поддерживается с декабря 2022 года
set /a score_atom-=15

rem Поиск максимума. При равенстве остается бесплатный Notepad++
set "result_tech=Notepad++"
set /a best_score=score_notepadpp
if %score_sublime% gtr %best_score% set "result_tech=Sublime Text"
if %score_sublime% gtr %best_score% set /a best_score=score_sublime
if %score_atom% gtr %best_score% set "result_tech=Atom"
if %score_atom% gtr %best_score% set /a best_score=score_atom

echo.
echo === Профиль проекта ===
echo Масштаб: %profile_scale%   Бюджет: %profile_budget%   Сроки: %profile_time%
echo Квалификация: %profile_skill%   Плагины: %profile_plugins%   Файлы: %profile_files%   ОС: %profile_os%
echo.
echo === Баллы ===
echo Sublime Text: %score_sublime%
echo Atom:         %score_atom%  (учтен штраф 15 за прекращение поддержки)
echo Notepad++:    %score_notepadpp%
echo.
echo Рекомендация: %result_tech%
echo.
echo Последствия выбора:
if "%result_tech%"=="Sublime Text" echo - Высокая скорость и разные ОС, но лицензии платные.
if "%result_tech%"=="Atom" echo - Бесплатно, но нет обновлений и исправлений безопасности.
if "%result_tech%"=="Notepad++" echo - Бесплатно и быстро, но официально только для Windows.
if "%result_tech%"=="Notepad++" if %profile_os%==2 echo - Внимание: пользователям Linux и macOS понадобится замена.
echo.
pause
exit /b 0
