setlocal EnableDelayedExpansion

set "end_mark=|"
set "positn_path=.\funcs\labels\sort\utils\positions.bat"
set brk=^




call %*

goto :eof



rem !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
rem This function needs revisions to account for situations
rem     where the BRIDGE is actually a ROM name.

rem How do we implement this and have it working correctly,
rem     despite our test data not having a ROM descriptor
rem     within the file name.
rem !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
rem Use this function to save bridges, indivs, or nested labels
:labels
    setlocal

    
    set "encl_args=%~1"
    set "src=%~2"
    rem echo ENC SRC "!src!"
    
    rem partially or fully encapsulated label, OR BRIDGE
    set "item="
    
    rem 4_obj_type= BRIDGE, INDIV, ROM, or NESTED
    set "4_obj_type="

    rem open-started OPN_STRTD, open-ended OPN_ENDD, closed, BRDG?
    set "nest_type="
    set "name="
    set "no_init_space="
    
    for /f "tokens=1 delims=|" %%i in ("!encl_args!") do (
        set "item=%%i"
    )
    for /f "tokens=2 delims=|" %%i in ("!encl_args!") do (
        set "4_obj_type=%%i"
    )
    for /f "tokens=3 delims=|" %%i in ("!encl_args!") do (
        set "nest_type=%%i"
    )
    
    for /f "tokens=4 delims=|" %%i in ("!encl_args!") do (
        set "name=%%i"
    )
    
    for /f "tokens=5 delims=|" %%i in ("!encl_args!") do (
        set "no_init_space=%%i"
    )
    
   
    set "orig_item=!item!"

    rem echo encapped/labels "!name!"
    

    SET "is_blank="
    set "isap=.\funcs\labels\sort\utils\spaces\bridge.bat"
    call "!isap!" :is_space "!item!"
    for /f "tokens=1 delims=|" %%i in (return.txt) do (
        set "is_blank=%%i"
    )
    rem echo "!is_blank!"

    rem Need to exclude  bridges that need future recursion using DOIR# & DOIL#
    rem I might have an existing function that can be used to identify bridges matching these characteristics.
    set file=bridges.txt
    set "file_code=BRIDG"


   
    
    if "!4_obj_type!" equ "INDIV" (
        set file=indivs.txt
        set "file_code=INDVS"
    )

    if "!4_obj_type!" equ "ROM" (
        set file=rom.txt
        set "file_code=ROM"
    )

    if "!4_obj_type!" equ "NESTED" (
        rem have alternate
        set file=nested_line.txt
        set "file_code=NSTD_LN"
    )


    if "!is_blank!" neq " " (
        set "file_code=SPCS"
        set file=spaces.txt
        

        rem have alternate
        if exist is_nested.txt (
            set file=nested_line.txt
            set "file_code=NSTD_LN"
        )
    )

    set "rom_item=!item!"




    set "space_path=.\funcs\labels\sort\utils\spaces\save.bat"
    set "space_args=!4_obj_type!|!nest_type!|!is_blank!|!orig_item!|"
    call "!space_path!" :retain "!space_args!"

    for /f "tokens=1 delims=|" %%i in (return.txt) do (
        set "item=%%i"
    )
    set "item=!item!!end_mark!"
    set "orig_item=!item!"

    rem echo prepped ITEM "!item!"
    
    REM This, incorrectly, might include the first instance of a bridge
    rem within the file name, as a ROM descriptor when it should remain
    rem a bridge.
   
    
    

    rem echo ITME "!item!"
    set "rom="
    if exist rom.txt (
        
        for /f "tokens=1 delims=|" %%i in (rom.txt) do (
            set "rom=%%i"
        )
        if "!rom!|" equ "!item!" (
            exit /b
        )
    )

    
  

    rem Saving the first instace of a bridge, indiv or nested label
    if not exist "!file!" (
        set "1st_args=!4_obj_type!\!item!\!is_blank!\1\!file_code!\!no_init_space!\!name!\"
        
        call :1st_instance_of_type "!1st_args!" "!src!"
        exit /b
    )


    rem last label of nested
    if "!nest_type!" equ "OPN_STRTD" (
        call :is_opn_started "!file_code!" "!4_obj_type!" "!is_blank!"
        exit /b
    )
    
    set "sub_args=!file_code!\!nest_type!\!item!\!4_obj_type!\!is_blank!\!name!\!no_init_space!\"
    rem call :subsequents "!file_code!" "!nest_type!" "!item!" "!4_obj_type!" "!is_blank!" "!name!" "!spaceless!"
    call :subsequents "!sub_args!" "!src!"

    endlocal
exit /b







:1st_instance_of_type
    setlocal

    set "1st_args=%~1"
    set "src=%~2"

    set "4_obj_type="
    set "write_this="
    set "is_blank="
    set "qty="
    set "code="
    set "rom_item="
    set "name="

    for /f "tokens=1 delims=\" %%i in ("!1st_args!") do (
        set "4_obj_type=%%i"
    )
    for /f "tokens=2 delims=\" %%i in ("!1st_args!") do (
        set "write_this=%%i"
    )
    for /f "tokens=3 delims=\" %%i in ("!1st_args!") do (
        set "is_blank=%%i"
    )
    for /f "tokens=4 delims=\" %%i in ("!1st_args!") do (
        set "qty=%%i"
    )
    for /f "tokens=5 delims=\" %%i in ("!1st_args!") do (
        set "code=%%i"
    )
    for /f "tokens=6 delims=\" %%i in ("!1st_args!") do (
        set "rom_item=%%i"
    )
    for /f "tokens=7 delims=\" %%i in ("!1st_args!") do (
        set "name=%%i"
    )
   

    
    if "!code!" equ "" ( exit /b )

    set "file="
    set "colct_path="
    if "!code!" equ "BRIDG" (
        set file=bridges.txt
        set "colct_path=LABELS\BRIDGES"
    )

    if "!code!" equ "ROM" (
        set file=rom.txt
        set "colct_path=LABELS\ROMS"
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

    if "!file!" equ "" (
        exit /b
    )




    echo !write_this! > !file!
    if "!colct_path!" neq "" (
        rem Echo encapped.bat - "!colct_path!\!rom_item!\!name!"

        set "get_path=.\funcs\labels\sort\collect.bat"
        call "!get_path!" :get "!colct_path!\!rom_item!\" "!name!" "!src!"
    )

    

    if "!4_obj_type!" NEQ "NESTED" (
        call "!positn_path!" :list "!4_obj_type!" "!qty!" "!write_this!" "!is_blank!"
    )

    endlocal
exit /b


:is_opn_started
    setlocal
    set "code=%~1"
    set "4_obj_type=%~2"
    set "is_blank=%~3"

    if "!code!" equ "" ( exit /b )

    set "file="
    if "!code!" equ "BRIDG" (
        set file=bridges.txt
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

    if "!file!" equ "" (
        exit /b
    )




    del is_nested.txt
    set "old_line="


        rem getting items from the nestd_line file
        for /f "tokens=1 delims=|" %%i in (!file!) do (
            set "old_line=!old_line!%%i"
        )

        rem add item to content from line file
        set "new_nested=!old_line!!item!|"
        
         
        set /a qty=0
        rem read all contents from nested file
        if exist nested.txt (
            set "old_nested="
            for /f "tokens=1 delims=|" %%i in (nested.txt) do (
                set "old_nested=!old_nested!%%i!brk!"
                set /a qty+=1
            )
        )


        rem add new nested line to existing content from nested file
        set "old_nested=!old_nested!!new_nested!"

        rem getting items from primary file
        rem quantity for the label of the same type
        
        del !file!



        set /a qty+=1

        echo !old_nested! > nested.txt
    
        call "!positn_path!" :list "!4_obj_type!" "!qty!" "!new_nested!" "!is_blank!"
    endlocal
exit /b

:subsequents
    setlocal

    set "code=%~1"
    set "nest_type=%~2"
    set "end_marked_item=%~3"
    set "4_obj_type=%~4"
    set "is_blank=%~5"
    set "name=%~6"
    set "orig_item=%~7"

    set "sub_args=%~1"
    set "src=%~2"

    set "code="
    set "nest_type="
    set "end_marked_item="
    set "4_obj_type="
    set "is_blank="
    set "name="
    set "orig_item="


    for /f "tokens=1 delims=\" %%i in ("!sub_args!") do (
        set "code=%%i"
    )
    for /f "tokens=2 delims=\" %%i in ("!sub_args!") do (
        set "nest_type=%%i"
    )
    for /f "tokens=3 delims=\" %%i in ("!sub_args!") do (
        set "end_marked_item=%%i"
    )
    for /f "tokens=4 delims=\" %%i in ("!sub_args!") do (
        set "!4_obj_type=%%i"
    )
    for /f "tokens=5 delims=\" %%i in ("!sub_args!") do (
        set "is_blank=%%i"
    )
    for /f "tokens=6 delims=\" %%i in ("!sub_args!") do (
        set "name=%%i"
    )
    for /f "tokens=7 delims=\" %%i in ("!sub_args!") do (
        set "orig_item=%%i"
    )


    if "!code!" equ "" ( exit /b )

    set "file="
   
    if "!code!" equ "BRIDG" (
        set file=bridges.txt
        set "colct_path=LABELS\BRIDGES"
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

    if "!file!" equ "" (
        exit /b
    )

    set /a qty=0
    
    set "gets_path=.\funcs\labels\sort\utils\file.bat"
    set "gets_args=!end_marked_item!\!nest_type!\!code!\!name!\!orig_item!"

    call "!gets_path!" :gets_item "!gets_args!" "!src!"
    for /f "tokens=*" %%i in (return.txt) do (
        set /a qty=%%i
    )

    if "!4_obj_type!" neq "NESTED" (
        call "!positn_path!" :list "!4_obj_type!" "!qty!" "!end_marked_item!" "!is_blank!"
    )




    endlocal
exit /b