setlocal EnableDelayedExpansion
set "space_saver=#"
set delimtxt=delimited.txt

set "end_mark=|"
set brk=^



call %*

goto :eof





:is_item_all_spaces
    setlocal

    rem is:
    rem     bridge of at least 1 character,
    rem     indiv {label 1},
    rem     part of nested group {label 1, {label 2}, {label 3 }, ... label n},
    rem     or bridge of 1 or more spaces (ex: " ", "          ")
    set "item_from_name=%~1"

    set /a space_qty=0

    call ".\funcs\utils.bat" :delim_with_char "1" " " "!item_from_name!"
    for /f "tokens=1 delims=|" %%i in (%delimtxt%) do (
        if "%%i" equ " " (
            set /a space_qty+=1
        )
    )

    set "is_blank="
    if "!space_qty!" equ "1" (
        set "is_blank=T"
    )

    set "is_blank=!is_blank!|"

    if exist return.txt ( del return.txt )

    echo !is_blank! > return.txt

    endlocal
exit /b




:prep_item_with_spaces
    setlocal
    rem object from name, can be:
    rem     NESTED
    rem     INDIV
    rem     BRIDGE
    set "obj=%~1"

    rem encap style, can be:
    rem     {label 1
    rem     {label L}, 1 < L < n
    rem     {label n}
    set "encap=%~2"
    rem boolean flag 
    set "is_blank=%~3"

    rem item from name
    set "item=%~4"

    set "space_args=%~1"
    set "obj="
    set "encap="
    set "is_blank="
    set "item="

    for /f "tokens=1 delims=|" %%i in ("!space_args!") do (
        set "obj=%%i"
    )
    for /f "tokens=2 delims=|" %%i in ("!space_args!") do (
        set "encap=%%i"
    )
    for /f "tokens=3 delims=|" %%i in ("!space_args!") do (
        set "is_blank=%%i"
    )
    for /f "tokens=4 delims=|" %%i in ("!space_args!") do (
        set "item=%%i"
    )




    set "use=!space_saver!!item!"

    if "!obj!" EQU "NESTED" (

        if "!encap!" equ "OPN_ENDD" (
            set "use=!space_saver!!item!"
        )

        if "!encap!" equ "CLSD" (
            set "use=!item!"
        )

        if "!encap!" equ "OPN_STRTD" (
            set "use=!item!"
        )
    )



    if "!is_blank!" neq " " (
        set "use=!space_saver!!item!!end_mark!"
        if exist is_nested.txt (
            set "use=!item!!end_mark!"
        )
    )

    set "use=!use!!end_mark!"

    if exist return.txt ( del return.txt )
    echo !use! > return.txt
    endlocal
exit /b









:rec_remove_spaces
    setlocal

    set "code=%~1"
    set "item=%~2"

    set /a do_it=0
    if "!code!" equ "LABEL_NESTED" (
        set /a do_it+=1
    )
    if "!code!" equ "LABEL_NESTED2" (
        set /a do_it+=1
    )

    set "padded=\!item!"
    set "spc_indicator="
    call ".\funcs\utils.bat" :delim_with_char "1" " " "!padded!"
    for /f "tokens=1 delims=|" %%i in (%delimtxt%) do (
        set "spc_indicator=%%i"
    )

    call ".\funcs\utils.bat" :delim_with_char "2" " " "!padded!"
    for /f "tokens=1 delims=|" %%i in (%delimtxt%) do (
        set "t=%%i"
    )

    if "!spc_indicator!" equ "\" (
        if "!t!" neq " " (
            set /a do_it+=1
        )
    )


    

    
    
    set "return_this=!item!|"
    if "!do_it!" equ "0" (
          echo !return_this! > return.txt
          exit /b
    )

    rem if "!spc_indicator!" neq "\" (
    rem     echo !return_this! > return.txt
    rem     exit /b
    rem )

    set "mod="
    call :rec_blank "1" "!item!" ""
    for /f "tokens=1 delims=|" %%i in (return.txt) do (
        set "mod=%%i|"
    )
    rem echo MOD "!mod!"

    
    rem if "!mod!" neq " |" (
    echo !mod! > return.txt
    rem )

    endlocal
exit /b




:rec_blank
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
        rem if "!token!" neq "1" (
        set "saved=!saved!|"
        echo !saved! > return.txt
        
        exit /b
        rem )
    )

    if "!saved!" equ "" (
        set "saved=!item!"
    ) else (
        set "saved=!saved! !item!"
    )
    
    set /a token+=1
    call :rec_blank "!token!" "!phrase!" "!saved!"

    endlocal
exit /b


:final_space
    setlocal
    set "token=%~1"
    rem set "char=%~2"
    set "phrase=%~2"
    set "gathered=%~3"
    set "item="

    call ".\funcs\utils.bat" :delim_with_char "!token!" " " "!phrase!"
    for /f "tokens=1 delims=|" %%i in (%delimtxt%) do (
        set "item=%%i"
    )
    rem echo ITEM "!item!"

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