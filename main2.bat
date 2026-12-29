@ echo off

setlocal EnableDelayedExpansion
set delimtxt=delimited.txt
rem need LABELS\ROMS, LABELS\BRIDGES, LABELS\NESTED, LABELS\INDIVS
set "dir=LABELS - Copy"
call :all "!dir!"
rem call :find7z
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
        call ".\funcs\utils.bat" :slash_qty "1" "!path!"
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
    call :list2 "!dir!\INDIVS"
    call :list2 "!dir!\ROMS"
    rem call :list "!dir!\BRIDGES"
    call :list2 "!dir!\NESTED"
    endlocal
exit /b

:list2
    setlocal

    set "dir=%~1"
    for /d %%i in ("!dir!\*") do (
        call :delim_path "!dir!" "%%i"
    )

    endlocal
exit /b

:delim_path
    setlocal
    set "root=%~1"
    set "path=%~2"
    rem need 1st token, using \, within path
    rem 1st token=LABELS - Copy

    call ".\funcs\utils.bat" :delim_with_char "1" "\" "!path!"
    for /f "tokens=1 delims=|" %%i in (%delimtxt%) do (
        set "root=%%i"
    )


    rem need last token, using \, within path
    set "last_token="
    call ".\funcs\utils.bat" :slash_qty "1" "!path!"
    for /f "tokens=1 delims=|" %%i in (slash_qty.txt) do (
        set /a last_token=%%i-1
    )
    set "last="
    call ".\funcs\utils.bat" :delim_with_char "!last_token!" "\" "!path!"
    for /f "tokens=1 delims=|" %%i in (%delimtxt%) do (
        set "last=%%i"
    )
  
  
    set "root=!root!\ALL"
    ECHO ---
  
    call :rec2 "1" " " "!last!" "!root!" "!path!"
    endlocal
exit /b

:rec2
    setlocal
    rem echo REC
    set "token=%~1"
    set "char=%~2"
    set "phrase=%~3"
    set "root=%~4"
    set "path=%~5"

    set "item="
    call ".\funcs\utils.bat" :delim_with_char "!token!" "!char!" "!phrase!"
    for /f "tokens=1 delims=|" %%i in (%delimtxt%) do (
        set "item=%%i"
    )

    if "!item!" equ " " (
        rem echo **EMPTY CONTENTS OF DIR PATH 
        call :del "!path!"
        rem echo **DELETE DIR PATH "!path!"
        exit /b
    )
    rem echo "!item!"
    call :no_comma "!item!"
    for /f "tokens=1 delims=|" %%i in (return.txt) do (
        set "item=%%i"
    )

    rem echo no comma "!item!"
    if "!item!" neq " " (
        call :copy_2 "!path!" "!root!\!item!"
    )
    set /a token=!token!+1
    call :rec2 "!token!" "!char!" "!phrase!" "!root!" "!path!"
    endlocal
exit /b

:no_comma
    setlocal
    set "labels=%~1"

    set /a stop=0
    if "!labels!" equ "-" (
        set /a stop+=1
    )

    if "!labels!" equ "no" (
        set /a stop+=1
    )

    if "!labels!" equ "to" (
        set /a stop+=1
    )

    if "!stop!" neq "0" (
        set "empty=|"
        echo !empty! > return.txt
        exit /b
    )



    set "item="
    call ".\funcs\utils.bat" :delim_with_char "1" "," "!labels!"
    for /f "tokens=1 delims=|" %%i in (%delimtxt%) do (
        set "item=%%i|"
    )
    echo !item! > return.txt
    
    endlocal
exit /b


:copy_2
    setlocal
    set "path=%~1"
    set "dest=%~2"
   
    
    if not exist "!dest!" (
        echo MAKE ROOT "!dest!"
        md "!dest!"
    )
    for %%i in ("!path!\*") do (
        rem echo copy "%%i" into "!root!\!labels!"
        echo copy "%%i" into "!dest!"
        copy "%%i" "!dest!"
    )
    endlocal
exit /b

:del
    setlocal

    set "path=%~1"
    for %%i in ("!path!\*") do (
        echo DELETE FILE "%%i"
        del "%%i"
    )
    ECHO DELETE PATH "!path!"
    rd "!path!"
    endlocal
exit /b
