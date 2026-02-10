@echo off
echo. %1
set path=%1
set path1=%path:~1,-5%
echo %path1%
(
echo.^<table^>
echo.  ^<tr^>
echo.    ^<td style="background-color: #ffcccc; font-weight: bold;" colspan="9" align="center"^>Cue Sheet^</td^>
echo.  ^</tr^>
)> %path%.html
::# Source - https://superuser.com/a/1641405
::# Posted by Vomit IT - Chunky Mess Style
::# Retrieved 2026-02-09, License - CC BY-SA 4.0

start /wait /min Powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Get-ChildItem '%path%' | ForEach-Object {(Get-Content $_) -replace '""""', '\' | Set-Content cuesheet.temp}"

echo
for /f "tokens=1,2,3 delims=\" %%a in (cuesheet.temp) do (
  setlocal enabledelayedexpansion
  set fn=%%a
  set fn1=!fn:~0,3!
  echo AA fn1 !fn1!
  if "!fn1!"=="REM" (
    set fn2=!fn:~4,4!
    echo BB fn2 !fn2!
    if "!fn2!"=="DISC" (
      set fn3=!fn:~11,8!
      echo CC fn3 !fn3!
      (
        echo.  ^<tr^>
        echo.    ^<td style="background-color: #ffffcc; font-weight: bold;" align="center"^>Disc ID^</td^>
        echo.    ^<td style="background-color: #ffffcc;" colspan="8"^>!fn3!^</td^>
        echo.  ^</tr^>
      )>> %path%.html
    ) else if "!fn2!"=="COMM" (
      set fn3=%%b
      echo CC fn3 !fn3!
      (
        echo.  ^<tr^>
        echo.    ^<td style="background-color: #ffffcc; font-weight: bold;" align="center"^>Comment^</td^>
        echo.    ^<td style="background-color: #ffffcc;" colspan="8"^>%%b^</td^>
        echo.  ^</tr^>
      )>> %path%.html
    ) else if "!fn2!"=="COMP" (
      set fn3=%%b
      echo CC fn3 !fn3!
      (
        echo.  ^<tr^>
        echo.    ^<td style="background-color: #ffffcc; font-weight: bold;" align="center"^>Composer^</td^>
        echo.    ^<td style="background-color: #ffffcc;" colspan="8"^>%%b^</td^>
        echo.  ^</tr^>
      )>> %path%.html
    )
  ) else if "!fn1!"=="PER" (
      set fn2=%%b
      echo BB fn2 !fn2!
      (
        echo.  ^<tr^>
        echo.    ^<td style="background-color: #ccffcc; font-weight: bold;" align="center"^>Performer^</td^>
        echo.    ^<td style="background-color: #ccffcc;" colspan="8"^>%%b^</td^>
        echo.  ^</tr^>
      )>> %path%.html
  ) else if "!fn1!"=="TIT" (
      set fn2=%%b
      echo BB fn2 !fn2!
      (
        echo.  ^<tr^>
        echo.    ^<td style="background-color: #ccffcc; font-weight: bold;" align="center"^>Title^</td^>
        echo.    ^<td style="background-color: #ccffcc;" colspan="8"^>%%b^</td^>
        echo.  ^</tr^>
      )>> %path%.html
  )
  if "%%a"=="FILE " (
    if not "!section!"=="file" (
      echo.  ^<tr^>
      echo.    ^<td style="background-color: #ccccff; font-weight: bold;" colspan="2" align="center"^>File^</td^>
      echo.    ^<td style="background-color: #ccccff; font-weight: bold;" colspan="2" align="center"^>Track^</td^>
      echo.    ^<td style="background-color: #d4d4ff; font-weight: bold;" rowspan="2"^>Title^</td^>
      echo.    ^<td style="background-color: #d4d4ff; font-weight: bold;" rowspan="2"^>Performer^</td^>
      echo.    ^<td style="background-color: #d4d4ff; font-weight: bold;" rowspan="2"^>Composer^</td^>
      echo.    ^<td style="background-color: #ccccff; font-weight: bold;" colspan="2" align="center"^>Index^</td^>
      echo.  ^</tr^>
      echo.  ^<tr^>
      echo.    ^<td style="background-color: #cceeff; font-weight: bold;"^>Dir^</td^>
      echo.    ^<td style="background-color: #eeccff; font-weight: bold;"^>Type^</td^>
      echo.    ^<td style="background-color: #cceeff; font-weight: bold;"^>N^</td^>
      echo.    ^<td style="background-color: #eeccff; font-weight: bold;"^>Type^</td^>
      echo.    ^<td style="background-color: #cceeff; font-weight: bold;"^>#^</td^>
      echo.    ^<td style="background-color: #eeccff; font-weight: bold;"^>Duration^</td^>
    )>> %path%.html & set section=file
    if "!bkg!"=="0" ((
      echo.  ^</tr^>
      echo.  ^<tr style="background-color: #f4f4f4"^>
      echo.    ^<td^>%%b^</td^>
      echo.    ^<td^>%%c^</td^>
    )>> %path%.html) else (
      echo.  ^</tr^>
      echo.  ^<tr style="background-color: #d4d4d4"^>
      echo.    ^<td^>%%b^</td^>
      echo.    ^<td^>%%c^</td^>
    )>> %path%.html
  ) else if "!section!"=="file" (
    set Params=%%a
    for /f "tokens=1*" %%A in ("!Params!") do set "Params0=%%A" & set "ParamsA=%%B"
    set Params1=!Params0:~0,3!
    echo. Params !Params! Params0 !Params0! ParamsA !ParamsA! Params1 !Params1!
    if "!Params1!"=="TRA" (
      set ParamsB=!ParamsA:~0,2!
      set ParamsC=!ParamsA:~3!
      echo. ParamsB !ParamsB! Paramsc !ParamsC!
      (
        echo.    ^<td^>!ParamsB!^</td^>
        echo.    ^<td^>!ParamsC!^</td^>
      )>> %path%.html
    ) else if "!Params1!"=="TIT" (
      (
        echo.    ^<td^>%%b^</td^>
      )>> %path%.html
    ) else if "!Params1!"=="PER" (
      (
        echo.    ^<td^>%%b^</td^>
      )>> %path%.html
    ) else if "!Params1!"=="REM" (
      set ParamsB=!ParamsA:~0,3!
      if "!ParamsB!"=="COM" (
        (
          echo.    ^<td^>%%b^</td^>
        )>> %path%.html
      )
    ) else if "!Params1!"=="IND" (
      set ParamsB=!ParamsA:~0,2!
      set ParamsC=!ParamsA:~3!
      echo. ParamsB !ParamsB! Paramsc !ParamsC!
      (
        echo.    ^<td^>!ParamsB!^</td^>
        echo.    ^<td^>!ParamsC!^</td^>
      )>> %path%.html
    )
  )
  if not "!section!"=="file" (
    set bkg=0
  ) else if "%%a"=="FILE " (
    if "!bkg!"=="1" (
      set bkg=0
    ) else set bkg=1
  )
  echo. SECCION: !section!
  echo. COLOR: !bkg!
  for /f "tokens=1,2 delims=\" %%A in ("!section!\!bkg!") do (endlocal & set "section=%%~A" & set bkg=%%~B)
)
(
  echo.  ^</tr^>
)>> %path%.html
del /f "cuesheet.temp"
echo.[1;32m//////////
echo.[1;32m// Done //
echo.[1;32m//////////[1;0m
pause
