setlocal EnableDelayedExpansion
set delimtxt=delimited.txt
set brk=^



call %*

goto :eof


:text_type
    setlocal
    set "type_args=%~1"

    set "left="
    set "right="
    set "item="

    for /f "tokens=1 delims=|" %%i in ("!type_args!") do (
        set "left=%%i"
    )
    for /f "tokens=2 delims=|" %%i in ("!type_args!") do (
        set "right=%%i"
    )
    for /f "tokens=3 delims=|" %%i in ("!type_args!") do (
        set "item=%%i"
    )
    for /f "tokens=4 delims=|" %%i in ("!type_args!") do (
        set "from_item=%%i"
    )


    
rem echo CALL TEXT_TYPE
rem ECHO "!left!"
rem echo "!right!"
rem echo "!item!"
rem echo "!from_item!"
    rem encap structures within file names
    rem "bridge(label)"
    rem "(label)"
    rem "....bridge(label)bridge(label)....."
    rem "....(label)(label)..."
    rem "....bridge(label)(label)...."
    rem "...(label)(label)bridge...."

    rem "....bridge(label (label) (label) label)..."
    rem "....bridge(label (label) (label) label)bridge(label (label) (label) label)..."
    rem "....bridge(label (label) (label) label)(label (label) (label) label)..."
    rem "....(label (label) (label) label)(label (label) (label) label)bridge..."

    rem change item -> to -> padded item

    rem item                            padded item
    rem -----                           -------------


    rem "bridge"                          "PADbridge"
    rem     1                                   1

    rem "bridge(label"                    "PADbridge(label"
    rem     1   2                           1           2
    
    rem "bridge(label (label"             "PADbridge(label (label"
    rem     1   2       3                   1       2       3
    
    rem " label"                           "PAD label"
    rem     1                               1

    rem ""                          "PAD"
    rem 1                            1
    
    rem " "                         "PAD "
    rem 1                           1
    
    rem "(label"                    "PAD(label"
    rem     1                       1       2
    
    rem "(label (label"             "PAD(label (label"
    rem     1   2                   1       2       3



    rem variables representative of text previously collected using token values
    set "first="
    set "sec="
    set "third="


    call :3_parts "!item!" "!left!"
    for /f "tokens=1 delims=|" %%i in (return.txt) do (
        set "first=%%i"
    )
    for /f "tokens=2 delims=|" %%i in (return.txt) do (
        set "sec=%%i"
    )
    for /f "tokens=3 delims=|" %%i in (return.txt) do (
        set "third=%%i"
    )
    
    
    REM save whether string is bridge, nested, or indiv encapsulator


    rem applies to bridge B, last nested label L, 
    rem B (label (label) (label) L) B
    rem B (label) B
    if "!from_item!" equ "!item!" (
        call :bridge_or_last_nest_label "!left!" "!right!" "!from_item!"
        exit /b

    )


    rem Applies to bridge B, as in:
    rem B(label) -- indiv encapsulator

    rem Apples to bridges B1 and B2, as in:
    rem B1(label (label)|B2(label)| label), -- nested encapsulator
    rem B1="bridge", " "<space>, ""<no space>,
    rem B2=" "<space>
    if "PAD!from_item!" equ "!first!" (
        call :bridge_or_nest_space
        exit /b
    )

    rem applies to label L
    rem "PAD(L)""
    rem "PADbridge(L)"
    rem PAD(L (x) (x) x)
    rem PADbridge(L (x) (x) x)
    if "!from_item!" equ "!sec!" (
        call :indiv_label_or_1st_nest_label "!left!" "!right!" "!from_item!" "!third!"
        exit /b
    )


    rem Applies to label L:
    rem PAD(x (L) (L) (L)... x)
    rem PADbridge(x (L) (L) (L)... x)
    rem PAD(x), which has non-existent L
    call :other_labels "!left!" "!right!" "!from_item!"

    endlocal
exit /b















rem Identify whether item has:
rem * a bridge
rem * an indiv label
rem * a nested label with its accompanying sibling label (a 2nd nested label)
:3_parts
    setlocal

    set "item=%~1"
    set "left=%~2"

    call ".\funcs\utils.bat" :delim_with_char "1" "!left!" "PAD!item!"
    for /f "tokens=1 delims=|" %%i in (%delimtxt%) do (
        set "first=%%i"
    )

    
    call ".\funcs\utils.bat" :delim_with_char "2" "!left!" "PAD!item!"
    for /f "tokens=1 delims=|" %%i in (%delimtxt%) do (
        set "sec=%%i"
    )

    
    call ".\funcs\utils.bat" :delim_with_char "3" "!left!" "PAD!item!"
    for /f "tokens=1 delims=|" %%i in (%delimtxt%) do (
        set "third=%%i"
    )

    set "out=!first!|!sec!|!third!|"
    echo !out! > return.txt

    endlocal
exit /b


:bridge_or_last_nest_label
    setlocal

    set "left=%~1"
    set "right=%~2"
    set "from_item=%~3"



    set "4_obj_type=BRIDGE"
    if not exist rom.txt (
        set "4_obj_type=ROM"
    )
    set "bridge=BRDG"
    set "nest_type=!bridge!"
    if exist is_nested.txt (
        set "4_obj_type=NESTED"
        set "open_started=OPN_STRTD"
        set "nest_type=!open_started!"
        call :encaptify "!open_started!" "!left!|!right!" "!from_item!"
    )

    call :prep_n_write "!4_obj_type!" "!nest_type!"

    endlocal
exit /b


:bridge_or_nest_space
    setlocal

    set "4_obj_type=BRIDGE"
    if not exist rom.txt (
        set "4_obj_type=ROM"
    )

    set "bridge=BRDG"
    set "nest_type=!bridge!"

    if exist is_nested.txt (
        set "4_obj_type=NESTED"
        set "nested=BRDG"
        set "nest_type=!nested!"        
    )
    
    call :prep_n_write "!4_obj_type!" "!nest_type!"
    endlocal
exit /b


:indiv_label_or_1st_nest_label
    setlocal

    set "left=%~1"
    set "right=%~2"
    set "from_item=%~3"
    set "third=%~4"


    rem set "nest_type=(indiv)"
    set "nest_type=CLSD"
    set "4_obj_type=INDIV"

    if "!third!" neq " " (
        set "nest_type=OPN_ENDD"
        set "4_obj_type=NESTED"
    )

    if exist is_nested.txt (
        set "4_obj_type=NESTED"
        rem set "nest_type=(NESTED)"
        set "nest_type=CLSD"
    )

    call :encaptify "!nest_type!" "!left!|!right!" "!from_item!"
    call :prep_n_write "!4_obj_type!" "!nest_type!"


    endlocal
exit /b

:other_labels
    setlocal

    set "left=%~1"
    set "right=%~2"
    set "from_item=%~3"

    set "4_obj_type=NESTED"
    ECHO "" > is_nested.txt

    set "nest_type=CLSD"

    call :encaptify "!nest_type!" "!left!|!right!" "!from_item!"
    call :prep_n_write "!4_obj_type!" "!nest_type!"

    endlocal
exit /b

:prep_n_write
    setlocal

    set "4_obj_type=%~1|"
    set "nest_type=%~2|"

    echo !4_obj_type! > 4_obj_type.txt

    if exist nest_type.txt ( del nest_type.txt )
    echo !nest_type! > nest_type.txt

    endlocal
exit /b


rem determine if encasulators are open-started, open-ended, or closed
rem open-ended: "(label 1 label2 label N..." -> 1
rem open-started: "label N-2, label N-1, label N)" -> 2
rem closed: "(label 1, label 2, .... labelN)" -> 3
:encaptify
    setlocal
    rem open-started, open-ended, or closed
    set "encap_type=%~1"
    set "encaptors=%~2"
    set "labels=%~3"

    rem store ecapsulators: (), {}, or []
    set left=
    set right=
    for /f "tokens=1 delims=|" %%i in ("!encaptors!") do (
        set "left=%%i"
    )
    for /f "tokens=2 delims=|" %%i in ("!encaptors!") do (
        set "right=%%i"
    )


    rem bridge only

    rem open-ended
    set "use=!left!!labels!"


    rem open-started
    if "!encap_type!" equ "OPN_STRTD" (
        set "use=!labels!!right!"
    )

    rem closed
    if "!encap_type!" equ "CLSD" (
        set "use=!left!!labels!!right!"
    )

   
    set "use=!use!|"
    echo !use! > encaptified.txt
    
    endlocal
exit /b