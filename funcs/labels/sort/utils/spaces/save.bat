setlocal EnableDelayedExpansion
set "space_saver=#"
set delimtxt=delimited.txt

set "end_mark=|"
set brk=^



call %*

goto :eof



:retain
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