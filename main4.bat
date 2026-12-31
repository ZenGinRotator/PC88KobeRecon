@ echo off
setlocal EnableDelayedExpansion
set delimtxt=delimited.txt


set "src=ARCHV_RECON_SAMPLE"
call :start "!src!"

echo -- END --
pause

:start
    setlocal
    set "src=%~1"

    
    for /d %%i in ("!src!\*") do (
        rem echo "%%i"
        set "rom_set=%%i"
        for %%j in ("!rom_set!\*") do (
            rem echo "%%j"

            rem Need file name only, with or without extension?

            call ".\funcs\encaps\last.bat" :recurse_to_end "1" "\" "%%j"
            for /f "tokens=1 delims=|" %%k in (old_item.txt) do (
                set "file=%%k"
            )
            echo FILE "!file!"



            
            rem no extension:
            rem d88, t88, tl1,
            rem gif, png, pdf
            rem txt
            rem wav, mp3

            rem need to address 7z within unzipped directory
            rem file might have more than one "." character
            call :name_only "1" "." "!file!" ""
            for /f "tokens=1 delims=|" %%i in (return.txt) do (
                echo NAME ONLY "%%i"
                set "name=%%i"
            )
            for /f "tokens=2 delims=|" %%i in (return.txt) do (
                echo EXTN "%%i"
                set "extn=%%i"
            )

            if "!name!.!extn!" neq "!file!" (
                echo ERROR
                pause
            )



        )


    )

    endlocal
exit /b

:name_only
    setlocal
    set "token=%~1"
    set "char=%~2"
    set "name=%~3"
    set "part=%~4"

    call ".\funcs\utils.bat" :delim_with_char "!token!" "!char!" "!name!"
    for /f "tokens=1 delims=|" %%i in (%delimtxt%) do (
        set "item=%%i"
    )

    call :find_extn "!item!"
    for /f "tokens=1 delims=|" %%i in (return.txt) do (
        set "extn=%%i"
    )

    if "!extn!" neq " " (
        set "out=!part!|!extn!|"
        echo !out! > return.txt
        exit /b
    )



    if "!token!" equ "1" (
        set "part=!item!"
    ) else (
        set "part=!part!!char!!item!"
    )

    set /a token=!token!+1
    call :name_only "!token!" "!char!" "!name!" "!part!"

    endlocal
exit /b

:find_extn
    setlocal
    set "part=%~1"

    call ".\funcs\utils.bat" :is_extn "!part!"
    for /f "tokens=1 delims=|" %%i in (return.txt) do (
        set "stop=%%i"
    )

    set "extn=|"

    if "!stop!" neq "0" (
        set "extn=!part!|"
    )

    echo !extn! > return.txt

    endlocal
exit /b