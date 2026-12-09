setlocal EnableDelayedExpansion

set delimtxt=delimited.txt
set brk=^



call %*

goto :eof

:slash_qty
    setlocal
    set "token=%~1"
    set "path=%~2"

    set item=
    call ".\funcs\utils.bat" :delim_with_char "!token!" "\" "!path!"
    for /f "tokens=1 delims=|" %%i in (%delimtxt%) do (
        set "item=%%i"
    )


    if "!item!" equ " " (
        set "token=!token!|"
        echo !token! > slash_qty.txt
        exit /b
    )

    set /a token=!token!+1

    call :slash_qty "!token!" "!path!"
    endlocal
exit /b

:do_match
    setlocal

    set "src=%~1"
    rem set "name=%~1"
    set /a qty=0
    rem call ".\funcs\encaps\last.bat" :find_last_char "hi" "\"
    REM call "funcs_rom_keywords.bat" :start_kywds "hi"
    rem set "src=SAMPLE\INDIV\STAGE_1\SUBSET\"
    
    set /a tok_qty=0
    call :slash_qty "1" "!src!"
    for /f "tokens=1 delims=|" %%i in (slash_qty.txt) do (
        set /a tok_qty=%%i 
    )

    echo TOK QTY "!tok_qty!"



    
    echo NEED A FUNCTION TO DELETE CONTENTS OF "LABELS\INDIVS", "LABELS\BRIDGES", "LABELS\NESTED", AND THESE DIRECTORIES
    echo NEED A FUNCTION TO CREATE THESE DIRECTORIES
    call :loop "!tok_qty!" "!src!"
    echo NEED A FUNCTION TO DELETE CONTENTS OF "LABELS\INDIVS", "LABELS\BRIDGES", "LABELS\NESTED", AND THESE DIRECTORIES


    

    endlocal
exit /b


:loop
    setlocal
    set "token=%~1"
    set "src=%~2"
    set "t1=(P1 +)  {C1 +} (P1 +) BRIDGE 2(P1 +) [S2 +] (P1 +) BRIDGE 3(P1.0 + (P2.1 +) (P2.2 +) P2.n +) {C3.0 + {C3.1 +} {C3.2 +} C3.n +} - Copy"
set "t2=(P1 +) Bridge 1 {C1 +} (P1 +) BRIDGE 2(P1 +) [S2 +] (P1 +) BRIDGE 3(P1.0 + (P2.1 +) (P2.2 +) P2.n +) {C3.0 + {C3.1 +} {C3.2 +} C3.n +} - Copy"
set "t3=(P1 +){C1 +} (P1 +) BRIDGE 2(P1 +) [S2 +] (P1 +) BRIDGE 3(P1.0 + (P2.1 +) (P2.2 +) P2.n +) {C3.0 + {C3.1 +} {C3.2 +} C3.n +} - Copy"    



set "t5=[S2 +] (P1 +) {C1+} - Copy"
set "t51=R[ S2 +] b1 [ St2 +[s2 ][ s3 ] s4 and another]B2(P1 +)B3 {C1+} - Copy"
set "t52=BR[S2 +] (P1 +) [S2 + [s] [s] s]{C1+} - Copy"
set "t53=[S2 +] (P1 +) {C1+}[S2 + [s] [s] s] - Copy"
set "t54=[S2 + [s] [s] s][S2 +] (P1 +) {C1+} - Copy"
set "t55=[S2 +] (P1 +) {C1+} - Copy"
set "t56=[S2 +] (P1 +) {C1+} - Copy"
set "t57=[S2 +] (P1 +) {C1+} - Copy"
set "t58=[S2 +] (P1 +) {C1+} - Copy"
set "t59=[S2 +] (P1 +) {C1+} - Copy"


set "t10=[S2 +](P1 +){C1+} - Copy"  
set "t4=[S2 +]  (P1 +)  {C1+} - Copy"
set "t8=[S2 +] BRIDGE 1 (P1 +)BRIDGE 2{C1+} - Copy" 


set "t6=[S2 + [s] [s] s] (P1 + (p) (p) (p) p) {C1+ {c} c} - Copy" 
set "t7=[S2 + [s] [s] s](P1 + (p) (p) (p) p){C1+ {c} c} - Copy" 
set "t11=[S2 + [s] [s] s]             (P1 + (p) (p) (p) p)   {C1+ {c} c} - Copy"
set "t8=[S2 +] BRIDGE 1 (P1 +)BRIDGE 2{C1+} - Copy"

set "t12=[S2 + [s] [s] s]BRIDGE 1(P1 + (p) (p) (p) p)BRIDGE 2{C1+ {c} c} - Copy"




set "t13=ROM[S2 + [s2] [s3] s4]BRIDGE 1(P1 + (p) (p) (p) p)BRIDGE 2{C1+ {c} c} - Copy"

set "t15=ROM[S2 +] (P1 +) {C1+} - Copy"
set "t110=ROM[S2 +](P1 +){C1+} - Copy"  
set "t14=ROM[S2 +]  (P1 +)  {C1+} - Copy"
set "t18=ROM[S2 +] BRIDGE 1 (P1 +)BRIDGE 2{C1+} - Copy" 


set "t16=ROM[S2 + [s] [s] s] (P1 + (p) (p) (p) p) {C1+ {c} c} - Copy" 
set "t17=ROM[S2 + [s] [s] s](P1 + (p) (p) (p) p){C1+ {c} c} - Copy" 
set "t111=ROM[S2 + [s] [s] s]             (P1 + (p) (p) (p) p)   {C1+ {c} c} - Copy"
set "t18=ROM[S2 +] BRIDGE 1 (P1 +)BRIDGE 2{C1+} - Copy"

set "t12=[S2 + [s] [s] s]BRIDGE 1(P1 + (p) (p) (p) p)BRIDGE 2{C1+ {c} c} - Copy"


set "t9=[S2 +]BRIDGE 1 (P1 +) BRIDGE 2 {C1+} - Copy"




     
  
    for %%i in ("!src!\*") DO (
        rem for %%i in ("SAMPLE\INDIV\STAGE_1\SUBSET\*") DO (
            rem for %%i in ("SAMPLE_FILE_NAMES\*") DO (
        set "path=%%i"
        echo PATH "!path!"
        REM echo PATH "!src!"
        set /a qty+=1
        echo ITEM QTY "!qty!"
        ECHO ---
        for /f "tokens=%~1 delims=\" %%j in ("!path!") do (
            set "file=%%j"
            
            call "funcs_rom_keywords.bat" :rom_n_labels "!file!" "!src!"
            del "!src!\!file!"
        )

        rem deleting the alts directory if the rom-specific directory has 
        rem     such a directory
        set "alts="
        for  %%j in ("!path!\*") do (
            echo alts ? "%%j"
        )

        for /d %%j in ("!path!\*") do (
            echo alts /d "%%j"
        )

        for %%j in ("!path!") do (
            echo /// "%%j"
        )

        for /d %%j in ("!path!") do (
            echo \\\ "%%j"
        )
        rem deleting the rom-specific directory
        rd "!path!"
    )
    rem set "del_path=.\funcs\delete.bat"
    rem call "!del_path!" :del_all_dir

    exit /b

    
     call "funcs_rom_keywords" :rom_n_labels ""
    
    rem exit /b
     call "funcs_rom_keywords" :rom_n_labels " "
    call "funcs_rom_keywords" :rom_n_labels "hi"
call "funcs_rom_keywords.bat" :rom_n_labels "!t51!"
call "funcs_rom_keywords.bat" :rom_n_labels "!t52!"
rem exit /b
call "funcs_rom_keywords.bat" :rom_n_labels "!t53!"
call "funcs_rom_keywords.bat" :rom_n_labels "!t54!"
exit /b


call "funcs_rom_keywords.bat" :rom_n_labels "!t13!"
call "funcs_rom_keywords.bat" :rom_n_labels "!t10!"
REM exit /b
call "funcs_rom_keywords.bat" :rom_n_labels "!t12!"    
call "funcs_rom_keywords.bat" :rom_n_labels "!t11!"
 call "funcs_rom_keywords.bat" :rom_n_labels "!t5!"
     call "funcs_rom_keywords.bat" :rom_n_labels "!t10!"
      call "funcs_rom_keywords.bat" :rom_n_labels "!t4!"
     call "funcs_rom_keywords.bat" :rom_n_labels "!t8!"
   
   call "funcs_rom_keywords.bat" :rom_n_labels "!t6!"
   call "funcs_rom_keywords.bat" :rom_n_labels "!t7!"

EXIT /B
      call "funcs_rom_keywords.bat" :rom_n_labels "!t13!"
         call "funcs_rom_keywords.bat" :rom_n_labels "!t110!"
      call "funcs_rom_keywords.bat" :rom_n_labels "!t14!"
         call "funcs_rom_keywords.bat" :rom_n_labels "!t18!"
    call "funcs_rom_keywords.bat" :rom_n_labels "!t16!"
    call "funcs_rom_keywords.bat" :rom_n_labels "!t17!"
    call "funcs_rom_keywords.bat" :rom_n_labels "!t111!"
    call "funcs_rom_keywords.bat" :rom_n_labels "!t18!"
   
   REM call "funcs_rom_keywords.bat" :rom_n_labels "!t11!"

     exit /b


   
    endlocal
exit /b
