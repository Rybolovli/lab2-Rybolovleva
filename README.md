# Лабораторная работа №2. Вариант 2: выбор текстового редактора для команды

## 1. Титульные данные

- ФИО: Рыболовлева Александра Андреевна
- Группа: 3525П1ИН2
- Лабораторная работа № 2
- Вариант: 2 (Sublime Text, Atom, Notepad++; команда из 8 разработчиков с ограниченным бюджетом)

## 2. Ссылка на репозиторий

https://github.com/Rybolovli/lab2-Rybolovleva

## 3. Листинги модулей

Файлы .bat сохранены в кодировке CP866 (кодировка русской консоли Windows).

### chapter1.bat: выбор редактора

- `choice` получает ответ, `if errorlevel` и `goto` направляют на нужную ветку.
- `set /a` начисляет баллы редакторам и заполняет профиль проекта.
- Побеждает редактор с наибольшим баллом, Atom получает штраф за прекращение поддержки.

```bat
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
```

### chapter2.bat: инспекция кода

- Подпрограмма `:ask` задает вопрос и считает верные ответы и очки.
- В конце выводятся точность и уровень ревьюера.

```bat
@echo off
chcp 866 >nul
cd /d "%~dp0"
cls

rem Счетчики
set /a viewed=0
set /a correct=0
set /a wrong=0
set /a points=0

echo === Модуль 2: инспекция кода плагинов редактора ===
echo За верный ответ +10 очков, за неверный -5 очков.
echo.

echo Фрагмент 1 (сохранение настроек редактора):
echo 10: def save_settings(path, text):
echo 11:     f = open(path, "w")
echo 12:     f.write(text)
echo 13:     return True
call :ask 3
echo Пояснение: файл открыт, но не закрыт. Нужен блок with.
echo.
pause
cls

echo Фрагмент 2 (расчет стоимости лицензий):
echo 20: def license_cost(developers):
echo 21:     return developers * 99
call :ask 4
echo Пояснение: 99 - число без названия. Нужна константа LICENSE_PRICE.
echo.
pause
cls

echo Фрагмент 3 (чтение темы оформления):
echo 30: def get_theme(settings):
echo 31:     if "theme" in settings:
echo 32:         theme = settings["theme"]
echo 33:     return theme
call :ask 1
echo Пояснение: если ключа нет, переменная theme не получит значение.
echo.
pause
cls

echo Фрагмент 4 (загрузка списка плагинов):
echo 40: def load_plugins():
echo 41:     with open("plugins.json") as f:
echo 42:         config = json.load(f)
echo 43:     return config["plugins"]
call :ask 5
echo Пояснение: нет try/except на случай, если файла нет или он поврежден.
echo.
pause
cls

echo Фрагмент 5 (название плагина):
echo 50: def plugin_title(name):
echo 51:     title = "Untitled"
echo 52:     title = name.strip()
echo 53:     return title
call :ask 2
echo Пояснение: значение из строки 51 сразу перезаписывается.
echo.
pause
cls

rem Процент точности и уровень ревьюера
set /a percentage=correct*100/viewed
set "result_level=Junior Reviewer"
if %percentage% geq 50 set "result_level=Middle Reviewer"
if %percentage% geq 80 set "result_level=Senior Reviewer"

echo === Итоговый отчет ===
echo Просмотрено фрагментов: %viewed%
echo Правильных ответов:     %correct%
echo Неправильных ответов:   %wrong%
echo Очки:                   %points%
echo Точность:               %percentage%%%
echo Уровень ревьюера:       %result_level%
echo.
pause
exit /b 0

rem Подпрограмма вопроса. %1 - номер правильного ответа
:ask
echo.
echo Какой дефект здесь скрыт?
echo   1. Неинициализированная переменная
echo   2. Мертвое присваивание
echo   3. Утечка ресурса
echo   4. Магическое число
echo   5. Отсутствие обработки ошибок
choice /c 12345 /n /m "Ваш ответ (1-5): "
set /a answer=%errorlevel%
set /a viewed+=1
echo.
if %answer%==%1 goto ask_right
set /a wrong+=1
set /a points-=5
echo Неверно. Правильный ответ: %1
exit /b 0
:ask_right
set /a correct+=1
set /a points+=10
echo Верно!
exit /b 0
```

### chapter3.bat: метод взвешенной суммы

- `:ask_weight` проверяет каждый вес, сумма весов должна быть равна 100.
- `:ask_score` принимает только оценки от 1 до 5.
- Баллы считаются по формуле S = Σ(W × X), ничья учитывается.

```bat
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
```

### lab_system.bat: главное меню

- Модули запускаются командой `call`, поэтому их результаты остаются в переменных.
- После пункта 4 отчет сохраняется в report.txt.

```bat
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
```

## 4. Скриншоты модулей

![Модуль 1](screen_module1.png)

![Модуль 2](screen_module2.png)

![Модуль 3](screen_module3.png)

## 5. Главное меню

![Главное меню](screen_menu.png)

## 6. Запуск всех модулей

![Все модули](screen_all.png)

## 7. Результаты запуска интегрированной системы

**Диалоги и вопросы.** В модуле 1 задавались вопросы о масштабе, бюджете, сроках, квалификации команды, плагинах, больших файлах и операционных системах. В модуле 2 нужно было определить тип дефекта в пяти фрагментах кода. В модуле 3 назначались веса трем критериям и ставились оценки трем редакторам.

**Рекомендации.**

- Модуль 1: Sublime Text (Sublime Text 45, Atom 5, Notepad++ 30).
- Модуль 2: 5 верных ответов из 5, точность 100%, 50 очков, Senior Reviewer.
- Модуль 3: веса 40, 30, 30; победил Notepad++ (410 против 380 у Sublime Text и 350 у Atom).

**Итоговый отчет** содержит дату, вариант, рекомендацию модуля 1, уровень ревьюера и победителя модуля 3. Он выведен на экран и сохранен в report.txt.

**Впечатления.** Система удобна: все модули запускаются из одного меню. Модули 1 и 3 дали разные рекомендации: в модуле 3 Notepad++ получил высокие оценки за скорость и стоимость, а в модуле 1 в пользу Sublime Text учитывались большие файлы и плагины. Значит, результат зависит от выбранных критериев и их весов.

## 8. Инструкция по запуску

1. Нужен компьютер с Windows 10 или 11.
2. На странице репозитория нажать **Code → Download ZIP**.
3. Распаковать архив (правая кнопка мыши → **Извлечь все**).
4. Дважды щелкнуть lab_system.bat.
5. Выбрать пункт меню цифрой и нажать Enter. В вопросах модулей достаточно нажать цифру.
