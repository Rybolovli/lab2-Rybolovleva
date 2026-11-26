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
