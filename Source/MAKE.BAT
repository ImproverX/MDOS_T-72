echo off
set TASMTABS=D:\Work\~TASM
set TASMOPTS=-85 -b
tasm os-t72m.asm
if ERRORLEVEL 1 pause
tasm _BE00h.asm
if ERRORLEVEL 1 pause
lzo28 -s _BE00h.obj _BE00h.lzo
tasm _E200h.asm
if ERRORLEVEL 1 pause
lzo28 -s _E200h.obj _E200h.lzo
tasm _F600h.asm
if ERRORLEVEL 1 pause
lzo28 -s _F600h.obj _F600h.lzo
copy /b os-t72m.obj+_BE00h.lzo+_E200h.lzo+_F600h.lzo os-t72m.rom
