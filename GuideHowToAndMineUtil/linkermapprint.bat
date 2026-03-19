@echo off
::echo %~1
::echo %~2
if "%~1".==. GOTO Default_cmd
GOTO ELSE_cmd

:Default_cmd
	linkermap -v ../build/some_output.map >> some_output_analyz.txt
	GOTO End
:ELSE_cmd
	linkermap %~1 ../build/some_output.map >> %2.txt


:End
@echo on