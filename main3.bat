@ echo off
setlocal EnableDelayedExpansion
set delimtxt=delimited.txt
set "src=LABELS - Copy\ALL"
rem call :derivs "!src!"
call :list
pause

:list
    setlocal
    set list=.\funcs\todo\labels\single_words.txt
    set "src=LABELS - Copy\ALL"
    set "dest=LABELS - Copy\DERIVS"

    rem read the file, find the filed item in the directory
    set /a ct=0
    for /f "tokens=*" %%i in (!list!) do (
        rem echo "%%i"
        set "dir=%%i"
        set /a ct=!ct!+1
        for  %%j in ("!src!\!dir!\*") do (
            rem echo "%%j"
            set "path=%%j"

            call ".\funcs\encaps\last.bat" :recurse_to_end "1" "\" "!path!"
            for /f "tokens=1 delims=|" %%k in (old_item.txt) do (
                set "file=%%k"
            )
            

            set "stop="
            call ".\funcs\utils.bat" :is_extn "!file!"
            for /f "tokens=1 delims=|" %%k in (return.txt) do (
                set "stop=%%k"
            )

            if "!stop!" equ "0" (
                rem echo "%%j"
                rem echo "!dir! - !file!"
                REM echo "!dest!\!dir! - !file!"
                if not exist "!dest!\!dir! - !file!" (
                    echo "" > "!dest!\!dir! - !file!"

                )

            )
        )
        echo "!ct!"
    )
    endlocal
exit /b


:derivs
    setlocal
    set "src=%~1"
    set "dest=LABELS - Copy\DERIVS"
    if not exist "!dest!" (
        md "!dest!"
    )

    for /d %%i in ("!src!\*") do (
        call ".\funcs\encaps\last.bat" :recurse_to_end "1" "\" "%%i"
        for /f "tokens=1 delims=|" %%j in (old_item.txt) do (
            set "dir=%%j"
        )

        for %%j in ("%%i\*") do (

            call ".\funcs\encaps\last.bat" :recurse_to_end "1" "\" "%%j"
            for /f "tokens=1 delims=|" %%k in (old_item.txt) do (
                set "file=%%k"
            )
            

            set "stop="
            call ".\funcs\utils.bat" :is_extn "!file!"
            for /f "tokens=1 delims=|" %%k in (return.txt) do (
                set "stop=%%k"
            )

            if "!stop!" equ "0" (
                echo "%%j"

                echo "" > "!dest!\!dir! - !file!"

            )
        )
    )

    
    endlocal
exit /b


rem function to capture directory name

rem to capture the file name

rem function to combine the captured directory and file names