setlocal EnableDelayedExpansion
set brk=^



set "gets_path=.\funcs\labels\sort\utils\file.bat"


call %*

goto :eof


:labels
    setlocal

    set "item="
    set "4_obj_type="
    set "name="
    set "no_init_space="

    set "uncl_args=%~1"
    set "src=%~2"
    rem echo UNI SRC "!src!"
    
    for /f "tokens=1 delims=|" %%i in ("!uncl_args!") do (
        set "item=%%i"
    )
    for /f "tokens=2 delims=|" %%i in ("!uncl_args!") do (
        set "4_obj_type=%%i"
    )
    for /f "tokens=3 delims=|" %%i in ("!uncl_args!") do (
        set "name=%%i"
    )
    for /f "tokens=4 delims=|" %%i in ("!uncl_args!") do (
        set "no_init_space=%%i"
    )

    
   


    if "!item!" equ " " (
        exit /b
    )

    set /a keep=0

    if "!4_obj_type!" equ "NESTED" (
        set /a keep+=1
    )
    if "!4_obj_type!" equ "INDIV" (
        set /a keep+=1
    )

    if "!keep!" equ "0" (
        exit /b
    )


    set "code=LABEL_NESTED"
    if "!4_obj_type!" equ "INDIV" (
        set "code=LABEL_INDIV"
    )


    rem This function places bridges, indiv lables, and 
    rem     groups of nested labels on separate lines 
    rem     within respect text files
    rem A group of nested labels is defined as all nested 
    rem     labels belonging to the same group, and each
    rem     group is placed on its own line in txt file.
    rem echo -----------------
    set "gets_args=!item!\!4_obj_type!\!code!\!name!\!no_init_space!"
    rem echo UNCAPPED ARGS "!gets_args!"
    
    

    call "!gets_path!" :gets_item "!gets_args!" "!src!"

    rem This function places each nested label belonging to
    rem     the same group, on its own line.
    rem example using Group1 , Group2, etc
    rem g1_label1
    rem g1_label2
    rem g2_label1
    rem g2_label2
    rem g2_label3
    if "!code!" equ "LABEL_NESTED" (
        set "code=!code!2"
        set "gets_args=!no_init_space!\!4_obj_type!\!code!\!name!\!no_init_space!"
        call "!gets_path!" :gets_item "!gets_args!" "!src!"
    )

    

    endlocal
exit /b