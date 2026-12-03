setlocal EnableDelayedExpansion

set hep=has_encaps_pnth.txt
set hec=has_encaps_curl.txt
set hes=has_encaps_sqr.txt

set inp=is_nested_pnth.txt
set inc=is_nested_curl.txt
set ins=is_nested_sqr.txt

set grptxt=group.txt
set delimtxt=delimited.txt
set toktxt=tokens.txt
set encptd=encapsulated.txt
set onstxt=ones.txt
set brgtxt=bridges.txt
set brk=^




call %*

goto :eof

:id_label
    setlocal
    rem set "left=%~1"
    rem set "right=%~2"
    rem set "item=%~3"
    rem set "from_item=%~4"
    rem set "name=%~5"
    
    set "identifs=%~1"
    set "src=%~2"
    rem echo ----------------
    rem echo ID_LABEL , SRC "!src!"

    set "left="
    set "right="
    set "item="
    set "from_item="
    set "name="
    
    for /f "tokens=1 delims=|" %%i in ("!identifs!") do (
        set "left=%%i"
    )
    for /f "tokens=2 delims=|" %%i in ("!identifs!") do (
        set "right=%%i"
    )
    for /f "tokens=3 delims=|" %%i in ("!identifs!") do (
        set "item=%%i"
    )
    for /f "tokens=4 delims=|" %%i in ("!identifs!") do (
        set "from_item=%%i"
    )
    for /f "tokens=5 delims=|" %%i in ("!identifs!") do (
        set "name=%%i"
    )


    set "4_obj_type="
    set encap_item=

rem echo ID ITEM "!item!"
 

    rem if exist type.txt ( del type.txt )

    set "type_args=!left!|!right!|!item!|!from_item!|"
    set "type_path=.\funcs\labels\type.bat"
    call "!type_path!" :text_type "!type_args!"


    rem type.txt contains BRIDGE, INDIV, OR NESTED
    rem 4_obj_type=ROM, INDIV, NESTED, BRIDGE
    for /f "tokens=1 delims=|" %%i in (4_obj_type.txt) do (
        set "4_obj_type=%%i"
    )    
    

    rem File name does not have any encapsulators.
    rem Therefore don't need to look for an encapped item.
    
    if exist encaptified.txt (
        for /f "tokens=1 delims=|" %%i in (encaptified.txt) do (
            set "encap_item=%%i"
        )
    )

    REM nested_type=
    set nest_type=
    for /f "tokens=1 delims=|" %%i in (nest_type.txt) do (
        set "nest_type=%%i"
    )




    rem from item: string only
    rem 4_obj_type: 
    REM NESTED ( {label, {label}, {label} ),
    REM INDIV, ( {label} )
    REM or BRIDGE, <none>
   


    rem change to alphabetic identifier
    set "sort_item=!from_item!"
    if "!4_obj_type!" equ "INDIV" (
        set "sort_item=!encap_item!"
    )

    if "!4_obj_type!" equ "NESTED" (
        set "sort_item=!encap_item!"
        if "!from_item!" equ " " (
            set "sort_item=!from_item!"
        )
    )





    rem echo FROM ITEM "!from_item!"
    rem echo SORT ITEM "!sort_item!"
    rem Rove the spaces from the item
    set "no_init_space="
    set "space_path=.\funcs\labels\sort\utils\spaces\remove.bat"
    call "!space_path!" :init_n_end "!from_item!"
    for /f "tokens=1 delims=|" %%i in (return.txt) do (
        rem set "no_init_space=%%i"
    )

    
    
    rem echo NO INIT SPACE "!no_init_space!"

    rem call ".\funcs\labels\sort\utils\spaces.bat" :final_space "1" "!no_init_space!\" ""
    for /f "tokens=1 delims=|" %%i in (return.txt) do (
        rem echo GATHERED "%%i"
        set "no_init_space=%%i"
    )




    set "brdg_path=.\funcs\labels\sort\utils\spaces\bridge.bat"
    call "!brdg_path!" :is_space "!from_item!"
    set "has_space="
    for /f "tokens=1 delims=|" %%i in (return.txt) do (
        set "has_space=%%i"
    )

    

    if "!has_space!" neq "T" (
    rem from_item might be a single-spaced bridge or a multi-spaced bridge
    rem Need to exclude these
    rem echo item "!from_item!"
    rem echo no_i "!no_init_space!"
    




    
    rem DO A TEST ON NO-INIT-SPACE
    REM MAEK SURE THERE IS NO INIT SPACE, \text1 text2 vs. \ text1 text2
    rem Test for flushness on 1st word



    REM MAKE SURE THERE IS NO TERMINATING SPACE, text text2\ vs. text1 text2\
    rem Test for flushness on last word
    set "eval_path=.\funcs\labels\sort\utils\spaces\eval.bat"
    call "!eval_path!" :eval_ "!no_init_space!"
    
    )
    
    
    
    
    
    
    
    
    
    
    rem Collecting uncapped labels
    set "uncl_path=.\funcs\labels\sort\unencapped.bat"
    set "uncl_args=!from_item!|!4_obj_type!|!name!|!no_init_space!|"
    call "!uncl_path!" :labels "!uncl_args!" "!src!"

    rem exclude bridge that contains an optional chars
    rem Within 2nd or 3rd call of this recursive function,
    rem     where left and right primary characters are optional characters
    rem     we need to disregard the sorted_item because it is a bridge
    rem     that contains optional delimiting characters.
    

    rem Collecting encapsulated labels
    set "encl_path=.\funcs\labels\sort\encapped.bat"
    set "encl_args=!sort_item!|!4_obj_type!|!nest_type!|!name!|!no_init_space!|"
    call "!encl_path!" :labels "!encl_args!" "!src!"

    rem reconstruct file name here in realtime
    set "real_path=.\funcs\verify\realtime.bat"
    call "!real_path!" :reconstruct "!sort_item!"

    

    endlocal
exit /b
