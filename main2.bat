@ echo off

setlocal EnableDelayedExpansion
set delimtxt=delimited.txt
rem need LABELS\ROMS, LABELS\BRIDGES, LABELS\NESTED, LABELS\INDIVS
set "dir=LABELS"
rem call :rec "1" "hi there"
rem call :all "!dir!"
call :find7z
call ".\funcs\encaps\last.bat" :recurse_to_end "1" "." "this.has. many .extensiosn "
for /f "tokens=1 delims=|" %%i in (old_item.txt) do (
    echo LAST "%%i"
)
echo -- END --
pause
rem This algorith needs to be added to unzip algorithm
rem This algorithm needs a recursvie function with setting "." as delimiting character
rem     to account for file names containing "... Vol. ..." within the file name
:find7z
    setlocal
    set "src=LABELS - Copy\BRIDGES\.7z"
    for %%i in ("!src!\*") do (
        set "path=%%i"
        call ".\funcs_match_chars.bat" :slash_qty "1" "!path!"
        for /f "tokens=1 delims=|" %%j in (slash_qty.txt) do (
            set /a wrd_tokn=%%j-1
        )

        set "wrd="
        call ".\funcs\utils.bat" :delim_with_char "!wrd_tokn!" "\" "!path!"
        for /f "tokens=1 delims=|" %%j in (%delimtxt%) do (
            rem ECHO word "%%j"
            set "wrd=%%j"
        )
        call ".\funcs\encaps\last.bat" :recurse_to_end "1" "." "!wrd!"
        for /f "tokens=1 delims=|" %%i in (old_item.txt) do (
            rem echo LAST "%%i"
            set "last=%%i"
        )
        if "!last!" equ "7z" (
            echo "!wrd!" "!last!"
        )
    )
    
    endlocal
exit /b

:all
    setlocal
    set "dir=%~1"
    call :list "!dir!\INDIVS"
    call :list "!dir!\ROMS"
    rem call :list "!dir!\BRIDGES"
    call :list "!dir!\NESTED"
    endlocal
exit /b 
:list
    setlocal
    
    set "dir=%~1"
    for /d %%i in ("!dir!\*") do (
        rem echo  DIR "%%i"
        set "path=%%i"
        call ".\funcs_match_chars.bat" :slash_qty "1" "!path!"
        for /f "tokens=1 delims=|" %%j in (slash_qty.txt) do (
            rem echo "%%j"
            set /a wrd_tokn=%%j-1
            set "wrd=%%i"
        )
        set "src="
        call ".\funcs\utils.bat" :delim_with_char "1" "\" "!dir!"
        for /f "tokens=1 delims=|" %%j in (%delimtxt%) do (
            set "src=%%j"
        )
        call :delim "!wrd_tokn!" "!wrd!" "!path!" "!src!"
    )
    echo ---
    endlocal
exit /b


:delim
    setlocal
    set "wrd_tokn=%~1"
    set "dir=%~2"
    set "path=%~3"
    set "src=%~4"
    rem echo delim "!wrd_tokn!" "!dir!"
    for /f "tokens=%~1 delims=\" %%i in ("!dir!") do (
        echo subdir "%%i"
        call :rec "1" "%%i \" "!path!" "!src!"
    )
    
    endlocal
exit /b

:rec
    setlocal
    set "token=%~1"
    set "dir=%~2"
    set "path=%~3"
    set "src=%~4"
rem echo TOKEN "!token!" "!dir!"
    set "item="
    call ".\funcs\utils.bat" :delim_with_char "!token!" " " "!dir!"
    for /f "tokens=1 delims=|" %%i in (%delimtxt%) do (
        set "item=%%i"
    )
rem echo TEST "!item!"
    
    if "!item!" equ "\" (
        exit /b
    )

    rem echo item "!item!"
    call :de_comma "!item!" "!path!" "!src!"

    set /a token=!token!+1

    call :rec "!token!" "!dir!" "!path!" "!src!"
    endlocal
exit /b

rem remove commas appended at end of word
rem exclude "-" dashes when they occur as word
:de_comma
    setlocal
    set "wrd=%~1"
    set "path=%~2"
    set "src=%~3"
    rem catch "-"
    if "!wrd!" equ "-" (
        exit /b
    )

    set "item="
    call ".\funcs\utils.bat" :delim_with_char "1" "," "!wrd!"
    for /f "tokens=1 delims=|" %%i in (%delimtxt%) do (
        rem echo "%%i" will be a dir
        set "wrd=%%i"
        rem echo copy contents of path "!path!" into "!src!\ALL\!wrd!"
        call :copy_all "!path!" "!src!\ALL\!wrd!"
        REM NEED TO DIFFERENTIATE BETWEEN DIFFERENT FILE EXTENSIONS
        rem set "item=%%i"

    )


    endlocal
exit /b

:copy_all
    setlocal
    set "src=%~1"
    set "dest=%~2"
    for %%i in ("!src!\*") do (
        echo copy "%%i" into "!dest!"
    )
    set "dest=%~2"
    endlocal
exit /b