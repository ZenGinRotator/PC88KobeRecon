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



rem this function call is incorrect
:prep_files
    setlocal
    set "dpath=%~1"
    set "dest=%~2"
    set "labels=%~3"
    rem set "src=!path!"
    for %%i in ("!path!\*") do (
        set "fpath=%%i"
        echo FPATH "!fpath!"
        call ".\funcs\utils.bat" :slash_qty "1" "!fpath!"
        for /f "tokens=1 delims=|" %%j in (slash_qty.txt) do (
            set /a wrd_tokn=%%j-1
        )

        set "file="
        call ".\funcs\utils.bat" :delim_with_char "!wrd_tokn!" "\" "!fpath!"
        for /f "tokens=1 delims=|" %%j in (%delimtxt%) do (
            set "file=%%j"
        )
       
        if not exist "!dest!\!labels!" (
            echo 2. copy Labels "!labels!" into "!dest!"
            echo "" > "!dest!\!labels!"
        )

        call ".\funcs\encaps\last.bat" :recurse_to_end "1" "." "!file!"

        if not exist "!dest!\FILES\!file!" (
            echo 3. copy FILE "!file!" into "!dest!\FILES"
            copy "!fpath!" "!dest!\FILES"
        )


        for /f "tokens=1 delims=|" %%i in (old_item.txt) do (
            set "extn=%%i"
        )
     
        if not exist "!dest!\!extn!" (
            echo 4. extension "!extn!" in "!dest!"
            echo "" > "!dest!\!extn!"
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
        rem call :extension "%%i"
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
    set "labels_token="
    call ".\funcs\utils.bat" :slash_qty "1" "!path!"
    for /f "tokens=1 delims=|" %%i in (slash_qty.txt) do (
        set /a labels_token=%%i-1
    )
    set "labels="
    call ".\funcs\utils.bat" :delim_with_char "!labels_token!" "\" "!path!"
    for /f "tokens=1 delims=|" %%i in (%delimtxt%) do (
        set "labels=%%i"
    )
  
  
    rem call :extension "!path!"

    set "root=!root!\ALL"

    rem echo EXTENSION "!extension! INTO 
    ECHO =======================================================
  
    call :rec2 "1" " " "!labels!" "!root!" "!path!"
    call :del "!path!"
    endlocal
exit /b

:rec2
    setlocal
    rem echo REC
    set "token=%~1"
    set "char=%~2"
    set "labels=%~3"
    set "root=%~4"
    set "path=%~5"

    set "item="
    call ".\funcs\utils.bat" :delim_with_char "!token!" "!char!" "!labels!"
    for /f "tokens=1 delims=|" %%i in (%delimtxt%) do (
        set "item=%%i"
    )

    if "!item!" equ " " (
        rem echo **EMPTY CONTENTS OF DIR PATH 
        rem call :del "!path!"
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
        call :copy_2 "!path!" "!root!\!item!" "!labels!"
    )
    set /a token=!token!+1
    call :rec2 "!token!" "!char!" "!labels!" "!root!" "!path!"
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

    if "!labels!" equ "de" (
        set /a stop+=1
    )

    if "!labels!" equ "na" (
        set /a stop+=1
    )
    if "!labels!" equ "by" (
        set /a stop+=1
    )

    if "!labels!" equ "&" (
        set /a stop+=1
    )
    if "!labels!" equ "del" (
        set /a stop+=1
    )

    if "!labels!" equ "from" (
        set /a stop+=1
    )

    if "!labels!" equ "ga" (
        set /a stop+=1
    )

    if "!labels!" equ "in" (
        set /a stop+=1
    )
    if "!labels!" equ "la" (
        set /a stop+=1
    )

    if "!labels!" equ "las" (
        set /a stop+=1
    )

    if "!labels!" equ "mo" (
        set /a stop+=1
    )

    if "!labels!" equ "My" (
        set /a stop+=1
    )

    if "!labels!" equ "ne" (
        set /a stop+=1
    )

    if "!labels!" equ "ni" (
        set /a stop+=1
    )

    if "!labels!" equ "o" (
        set /a stop+=1
    )

    if "!labels!" equ "of" (
        set /a stop+=1
    )

    if "!labels!" equ "On" ()
    if "!labels!" equ "on" ()
    if "!labels!" equ "the" ()
    if "!labels!" equ "Out" ()
    if "!labels!" equ "the" ()
    if "!labels!" equ "The" ()
    if "!labels!" equ "wa" ()
    if "!labels!" equ "with" ()
    if "!label!" equ "x" (
        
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
    set "labels=%~3"
   
    
    if not exist "!dest!\FILES" (
        echo 1. MAKE ROOT "!dest!\FILES"
        md "!dest!\FILES"
    )

rem     for %%i in ("!path!\*") do (
rem         if not exist "!dest!\FILES\%%i" (
rem         echo 2. copy FILE "%%i" into "!dest!\FILES"
rem         rem copy "%%i" "!dest!\FILES"
rem         )
rem     )

    rem if not exist "!dest!\!labels!" (
    rem echo 3. copy LABELS "!labels!" into "!dest!"
    rem echo "" > "!dest!\!labels!"
    rem )
    rem need to save file describing file extension, list as text file
    rem example given .7z file -> convert to -> 7z.txt
    call :prep_files "!path!" "!dest!" "!labels!"
   
    ECHO -------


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
    rem if "!path!" equ "LABELS - Copy\INDIVS\A Ressha de Ikou" ( pause )
    rd "!path!"
    endlocal
exit /b
