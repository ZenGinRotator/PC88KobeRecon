setlocal EnableDelayedExpansion
rem set "space_saver=:"
set delimtxt=delimited.txt

set "end_mark=|"
set brk=^



call %*

goto :eof

:eval_
    setlocal
rem echo EVAL_
    set "item=%~1"
    call :first "!item!"
    call :last "1" "!item!"
    
    endlocal
exit /b

:first
    setlocal
    rem ECHO FIRST
    set "item=%~1"

    set "word="
    set "util_path=.\funcs\utils.bat" :delim_with_char "1" " " "\!item!"
    for /f "tokens=1 delims=|" %%i in (%delimtxt%) do (
        set "word=%%i"
    )

    set /a pass=0

    if "!first!" neq "\" (
    
        rem \first in, "first of many words in this phrase"
        set /a pass+=1
    )

    if "!first!" equ "\" (
        rem \ first in, "first of many words in this phrase"
        echo space is first char
        pause
    )

    endlocal
exit /b



:last
    setlocal
    rem ECHO LAST
    set "token=%~1"
    set "words=%~2"
    rem set "last=%~3"

    set item=
    set "util_path=.\funcs\utils.bat"
    call "!util_path!" :delim_with_char "!token!" " " "!words!\"
    for /f "tokens=1 delims=|" %%i in (%delimtxt%) do (
        set "item=%%i"
    )

    if "!item!" equ " " (
        exit /b
    )


    if "!item!" equ "\" (
        pause
        echo space is last char
    )


    set /a token=!token!+1
    call :last "!token!" "!item!"
    endlocal
exit /b