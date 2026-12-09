setlocal EnableDelayedExpansion
rem set "space_saver=:"
set delimtxt=delimited.txt

set "end_mark=|"
set brk=^



call %*

goto :eof


:init_n_end
    setlocal

    set "item=%~1"

    set /a do_it=0
   
   

    set "padded=\!item!"
    set "spc_indicator="
  

    set "mod="
    call :no_init "1" "!item!" ""
    for /f "tokens=1 delims=|" %%i in (return.txt) do (
        set "mod=%%i|"
    )
    
    call :final_space "1" "!mod!\" ""

    endlocal
exit /b




:no_init
    setlocal
    set "token=%~1"
    set "phrase=%~2"
    set "saved=%~3"

    set "item="
    call ".\funcs\utils.bat" :delim_with_char "!token!" " " "!phrase!"
    for /f "tokens=1 delims=|" %%i in (%delimtxt%) do (
        set "item=%%i"
    )

    if "!item!" equ " " (
        set "saved=!saved!|"
        echo !saved! > return.txt
        
        exit /b
    )

    if "!saved!" equ "" (
        set "saved=!item!"
    ) else (
        if "!item!" neq " " (
            set "saved=!saved! !item!"
        )
    )
    
    set /a token+=1
    call :no_init "!token!" "!phrase!" "!saved!"

    endlocal
exit /b


:final_space
    setlocal
    set "token=%~1"
    set "phrase=%~2"
    set "gathered=%~3"
    set "item="

    call ".\funcs\utils.bat" :delim_with_char "!token!" " " "!phrase!"
    for /f "tokens=1 delims=|" %%i in (%delimtxt%) do (
        set "item=%%i"
    )

    if "!item!" equ " " (
        set "gathered=!gathered!|"
        echo !gathered! > return.txt
        exit /b
    )

    set "orig_gathered=!gathered!"

    if "!gathered!" equ "" (
        set "gathered=!item!"
    ) else (
        if "!item!" neq "\" (
            set "gathered=!gathered! !item!"
        )
    )
    
    set "t="
    call ".\funcs\utils.bat" :delim_with_char "1" "\" "!gathered!"
    for /f "tokens=1 delims=|" %%i in (%delimtxt%) do (
        set "t=%%i"
    )

    rem echo T "!t!"

    if "!t!" neq " " (
        set "gathered=!t!"
    )

    if "!gathered!" equ "\" (
        set "gathered="
    )
 

    set /a !token+=1
    call :final_space "!token!" "!phrase!" "!gathered!"
    endlocal
exit /b