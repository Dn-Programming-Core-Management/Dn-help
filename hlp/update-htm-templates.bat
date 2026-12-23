@REM invoke this inside Dn-help/hlp
@REM usage: update-htm-templates.bat <input_file> <patch string> <input file>.htm <output file>.htm
@echo on
pandoc %1 -f gfm -t html5 > "%~n1_process.txt"
python ..\htm-patcher.py %3 %4 "%~n1_process.txt" %2
del "%~n1_process.txt
