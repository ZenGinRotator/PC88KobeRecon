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

rem The directory or file name may have 0, 1, 2, or 3 encapsulated groups of words.
rem Need to gather directory or file names by keywords encapsulated wthinin each group,
rem     and not collected by a category specified by the combination of all encapsulated 
rem     words from all groups within the directory or file name.

rem For each directory or file name
rem 1. determine if it has a nested or non-nested encapsulator and write status to file
rem 2. read its nested/non-nested state from file
rem 3. extract keywords from Groups 1, 2, 3, using the non-nested status of the 
rem     directory or file name
rem 4. sort directory or file names by Groups 1, 2, 3, or none (when there are no groups in the name)

rem need d88 t88 or .cmt file extensions only -- use counter > 0 accept, equ 0 -> reject


rem ROM_KEYWORDS
REM /INDIV_GROUP/LISTED_ONLY/<label 1, 2, or 3> **
REM /INDIV_GROUP/LSITED_AND_FILE/<label 1, 2, or 3>/<disk with <label 1, 2, or 3>> -- required to determine label of highest priority


REM /COMBO_GROUP/LISTED_ONLY/<label 1 and label 2 || label1 label2 label3>
REM /COMBO_GROUP/LISTED_AND_FILE/<label 1 and label 2 || label1 label2 label3>/<disk with <label1> <label2> <label3>> -- required to determine label of highest priority
rem ** partially done


rem Save by individual group (list of names and categorized names containing files)
rem save by all groups combined together

rem Need to find music in name title that is non-encapsulated





:exe_loop
    setlocal
    set /a q=0
    for %%i in ("SAMPLE_FILE_NAMES_PRIME\*") do (
        set /a q+=1
        for /f "tokens=2 delims=\" %%j in ("%%i") do (
            call :start_kywds "%%j"
            echo Q !q!
        )
    )
    endlocal
exit /b


:rom_n_labels
    setlocal
    set "name=%~1"
    set "src=%~2"
    call ".\funcs\delete.bat" :del_txts
    call :start_kywds "!name!" "!src!"
    rem call :print_all_txts
    


    call ".\funcs\verify\by_label.bat" :reconstruct2
    rem echo FINAL NAME "!name!"
    
    
    rem comparing the constructed file name with the file name
    
    set /a is_same=0
    call ".\funcs\verify\errors.bat" :reconstruct_errors "!name!" "" "ERRORS\RECONSTRUCT\REALTIME"
    for /f "tokens=1 delims=|" %%i in (return.txt) do (
        if "%%i" equ "T" (
            set /a is_same+=1
        )
    )



    call ".\funcs\verify\errors.bat" :reconstruct_errors "!name!" "BL" "ERRORS\RECONSTRUCT\BY_LABEL"
    for /f "tokens=1 delims=|" %%i in (return.txt) do (
        if "%%i" equ "T" (
            set /a is_same+=1
        )
    )
    if "!is_same!" equ "2" (
        echo MOVE NAME to a "done" folder
        set "old="
        for /f "tokens=*" %%i in (dest_dir.txt) do (
            rem set "old=!old!%%i!brk!"
            echo "" > "%%i"
        )
        rem echo ---- OLD ----
        rem ECHO "!old!"
        
        rem echo DEST_DIR "!dir!\!name!"
    )


    call ".\funcs\delete.bat" :del_txts
    endlocal
exit /b

:print_all_txts
    setlocal

    call :print_txt "R"
    call :print_txt "B"
    call :print_txt "I"
    call :print_txt "LI"
    call :print_txt "N"
    call :print_txt "LN"
    call :print_txt "LN2"
    call :print_txt "P"

    endlocal
exit /b

:start_kywds
    setlocal
   
    set "name=%~1"
    set "src=%~2"
 
    echo "!brk!"
    echo ----- "!name!" -----
    
    
   
    
    
    rem this function calls find_last_char, which populates chars.txt wit primary and option 1 & 2 chars
    call ".\funcs\encaps\chars.bat" :first_n_last "!name!" ""
    
    for /f "tokens=*" %%i in (chars.txt) do (
        REM echo CHARS.TXT "%%i"
    )

    for /f "tokens=1 delims=|" %%i in (chars.txt) do (
        set "left_char=%%i"
    )
    
    for /f "tokens=2 delims=|" %%i in (chars.txt) do (
        set "right_char=%%i"
    )
    
    for /f "tokens=3 delims=|" %%i in (chars.txt) do (
        set "optn_one_left=%%i"
    )
    
    for /f "tokens=4 delims=|" %%i in (chars.txt) do (
        set "optn_one_right=%%i"
    )
    
    for /f "tokens=5 delims=|" %%i in (chars.txt) do (
        set "optn_two_left=%%i"
    )
    
    for /f "tokens=6 delims=|" %%i in (chars.txt) do (
        set "optn_two_right=%%i"
    )

    set "token=1"
    set "primes=!left_char!|!right_char!"
    set "o1s=!optn_one_left!|!optn_one_right!"
    set "o2s=!optn_two_left!|!optn_two_right!"
    set "recs=!token!|!primes!|!name!|!o1s!|!o2s!"

   
    call ".\funcs\recurse\on_name.bat" :recurse_on_grp2 "!recs!" "!src!"
   
    endlocal
exit /b























REM -----------------------------------------------





rem ----------------------------------------
:print_txt
    setlocal
    set "item=%~1"
    set "type=%~1"

    
    set file=bridges.txt
    set "title=BRIDGES"
    if "!type!" equ "I" (
        set file=indivs.txt
        SET "title=INDIVS"
    )

    if "!type!" equ "R" (
        set file=rom.txt
        set "title=ROM"
    )


    rem use format argument
    if "!type!" equ "N" (
        set file=nested.txt
        set "title=NESTED"
    )

    if "!type!" equ "LN" (
        set file=label_nested.txt
        set "title=L_NESTED"
    )

    IF "!type!" equ "LI" (
        set file=label_indiv.txt
        set "title=L_INDIVS"
    )

    if "!type!" equ "LN2" (
        set file=label_nested2.txt
        set "title=L_NESTED2"
    )

    if "!type!" equ "P" (
        set file=positions.txt
        set "title=POSTN"
    )

    call :list_heading "!title!"
    for /f "tokens=1 delims=|" %%i in (return.txt) do (
        set "title=%%i"
    )

    set old=
    if not exist !file! ( exit /b )
    for /f "tokens=1 delims=|" %%i in (!file!) do (
        set "old=!old!%%i!brk!"
    )

    echo "!brk!"
    echo ______________
    echo "!title!"
    rem echo ______________
    echo "!old!"
     echo -------------


    endlocal
exit /B

:list_heading
    setlocal

    set "title=%~1"

    set "title=--- !title! ---|"
    echo !title! > return.txt
    endlocal
exit /b



















































































:start
    setlocal
    set "name=%~1"
    call :start_kywds "(" ")" "!name!" "{" "}" "[" "]"
    endlocal
exit /b














:disk_count_
    set "ext=%~1"
    rem set "dest_dir=%~2"
    set "file=%~2"
    set /a ct=0

    if "!ext!" equ ".d88" (
        set /a ct+=1
    )
    if "!ext!" equ ".t88" (
        set /a ct+=1
    )
    if "!ext!" equ ".cmt" (
        set /a ct+=1
    )

    echo !ct! > "!file!"
exit /b







:disk_count
    set "ext=%~1"
    set "dest_dir=%~2"
    set "file=%~3"
    set /a ct=0

    if "!ext!" equ ".d88" (
        set /a ct+=1
    )
    if "!ext!" equ ".t88" (
        set /a ct+=1
    )
    if "!ext!" equ ".cmt" (
        set /a ct+=1
    )

    echo !ct! > "!dest_dir!\!file!"
exit /b



