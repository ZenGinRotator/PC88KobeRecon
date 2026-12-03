setlocal EnableDelayedExpansion

set "end_mark=|"
set brk=^


call %*

goto :eof

rem use this function for reconstruction-related funcs
rem use this function for label-indivs, and label-nested
:gets_item
    setlocal
   
    set "gets_args=%~1"
    set "src=%~2"
    
    rem echo GETS ITEM SRC, "!src!"

    set "item="
    set "4_obj_type="
    set "code="
    set "name="
    set "orig_item="

    for /f "tokens=1 delims=\" %%i in ("!gets_args!") do (
        set "item=%%i"
    )
    for /f "tokens=2 delims=\" %%i in ("!gets_args!") do (
        set "4_obj_type=%%i"
    )
    for /f "tokens=3 delims=\" %%i in ("!gets_args!") do (
        set "code=%%i"
    )
    for /f "tokens=4 delims=\" %%i in ("!gets_args!") do (
        set "name=%%i"
    )
    for /f "tokens=5 delims=\" %%i in ("!gets_args!") do (
        set "orig_item=%%i"
    )



    set "colct_path="
    set "file="
    if "!code!" equ "BRIDG" (
        set file=bridges.txt
        SET "colct_path=LABELS\BRIDGES"
    )
    if "!code!" equ "INDVS" (
        set file=indivs.txt
        
    )
    if "!code!" equ "NSTD" (
        set file=nested.txt
    )
    if "!code!" equ "NSTD_LN" (
        set file=nested_line.txt
    )
    if "!code!" equ "SPCS" (
        set file=spaces.txt
    )

    if "!code!" equ "NAME" (
        set file=name.txt
    )

    if "!code!" equ "LABEL_NESTED" (
        set file=label_nested.txt
        
    )

    if "!code!" equ "LABEL_INDIV" (
        set file=label_indiv.txt
        SET "colct_path=LABELS\INDIVS"
    )

    if "!code!" equ "LABEL_NESTED2" (
        set file=label_nested2.txt
        rem change NESTED to NESTED2, to avoid line separator
        set "4_obj_type=!4_obj_type!2"
        set "colct_path=LABELS\NESTED"

    )

    if "!file!" equ "" (
        exit /b
    )

    set "separator=!brk!"

    set /a same_line=0

    call :item_separator "!4_obj_type!"
    for /f "tokens=1 delims=|" %%i in (return.txt) do (
        set "same_line=%%i"
    )


    
    if "!same_line!" neq "0" (
        set "separator="
    )

    set old=

    set /a qty=0
    if exist !file! (
        for /f "tokens=1 delims=|" %%i in (!file!) do (
            set "old=!old!%%i!separator!"
            set /a qty+=1
        )
    )



    set "old=!old!!item!"
    
    rem Need qty for numbered entry liste within positions.txt
    set /a qty+=1
    

    echo !old! > "!file!"

    echo !qty! > return.txt


    rem add the file name to its respective directory, as indicated within 
    rem     funcs\labels\sort\collect.bat
    REM Use this for paths
    if "!colct_path!" neq "" (
        rem echo file.bat - "!colct_path!\!orig_item!\!name!"
        
        set "get_path=.\funcs\labels\sort\collect.bat"
        call "!get_path!" :get "!colct_path!\!orig_item!\" "!name!" "!src!"
    )
    endlocal
exit /b



:item_separator
    setlocal

    rem encap style, can be:
    rem     {label 1
    rem     {label L}, 1 < L < n
    rem     {label n}

    set "encap=%~1"

    set /a same_line=0
    
    if not exist is_nested.txt (

        set "return=!same_line!!end_mark!"
        if exist return.txt ( del return.txt )
        echo !return! > return.txt
        exit /b
    )

    if "!encap!" equ "BRDG" (
        set /a same_line+=1
    )

    if "!encap!" equ "CLSD" (
        set /a same_line+=1
    )

    if "!encap!" equ "NESTED" (
        set /a same_line+=1
    )
    if "!encap!" equ "INDIV" (
        set /a same_line+=1
    )


    set "return=!same_line!!end_mark!"
    if exist return.txt ( del return.txt )
    echo !return! > return.txt
    endlocal
exit /b