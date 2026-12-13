rem Direcitories:
rem LABELS\INDIVS
REM LABELS\NESTED
REM LABELS\ROMS
REM LABELS\BRIDGES

rem Each directory will contain the file names
rem     containing the directory-specified item

rem Given file name:
rem     ROM 1 {indiv} (nested 1 (nested 2) nested 3) with a BRIDGE


REM LABELS\INDIV\indiv\ <the file name>
rem *



REM LABELS\NESTED\nested 1\<the file name>
REM LABLES\NESTED\nested 2\<the file name>
rem LABELS\NESTED\nested3\<the file name>




REM LABELS\ROMS\ROM 1\<the file name>




REM LABELS\BRIDGES\with a BRIDGE\<the file name>

setlocal EnableDelayedExpansion
set brk=^




call %*

goto :eof

:get
    setlocal
    set "dir=%~1"
    set "name=%~2"
    set "src=%~3"

    if "!src!" equ "" (
        rem echo MISSING src
        rem pause 
    )

    if not exist "!dir!\" (
        md "!dir!\"
    )
    
    set "d_slash="
    set "slsh_path=funcs_match_chars.bat"
    call "!slsh_path!" :slash_qty "1" "!dir!"
    for /f "tokens=1 delims=|" %%i in (slash_qty.txt) do (
        set "d_slash=%%i"
    )


    set "o_slash="
    call "!slsh_path!" :slash_qty "1" "!src!"
    for /f "tokens=1 delims=|" %%i in (slash_qty.txt) do (
        set "o_slash=%%i"
    )

    set /a sl_err=0
    if "!o_slash!" neq "3" (
        set /a sl_err+=1
    )
    if "!d_slash!" neq "4" (
        set /a sl_err+=1
    )

    if "!sl_err!" neq "0" (
        rem echo slash error
        rem pause
    )

    

    rem echo - "!dir!\!name!"
    rem echo - src "!src!"
    rem this is a destination dir with the accompanying file name
    rem Here we are creating an empty file with the same file name

    rem echo "" > "!dir!\!name!"

    rem set "dir=!dir!|"
    rem echo !dir! > dest_dir.txt
    rem set "old=!dir!"
    set "old="
    if exist dest_dir.txt (
        for /f "tokens=*" %%i in (dest_dir.txt) do (
            set "old=!old!%%i!brk!"
        )        

    )

    set "old=!old!!dir!\!name!"

    rem echo --- OLD ---
    rem echo "!old!"

    echo !old! > dest_dir.txt


    rem echo ---
    rem echo "!o_slash!"
    rem echo send "!src!\!name!" 
    rem echo "!d_slash!"
    rem echo to "!dir!\!name!"

    

    rem Need to copy the file from its origin directory to destination directory
    
    rem Syntax for copy command
    rem copy src_dir\file destination_dir\file
    endlocal
exit /b

:copy_file
    setlocal

    set "src=%~1"
    set "dir=%~2"
    set "name=%~3"

    copy "!src!\!name!" "!dir!\!name!"

    endlocal
exit /b