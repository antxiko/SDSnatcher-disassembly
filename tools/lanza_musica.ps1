# lanza_musica.ps1 -salida work/omsx_musica.txt -lista "14 - 27 work/b11_x.bin" [-cuadros 600] [-maquina Sony_HB-F900] [-todo]
# openMSX con el disco 1 original (.dmk, con la pista protegida) y el cartucho de sonido de SD Snatcher, y la sonda
# tools/omsx_musica.tcl (lo que el controlador escribe en el PSG y el SCC+ al pedirle cada musica de la lista).
param([string]$salida, [string]$lista, [int]$cuadros = 600, [string]$maquina = "Sony_HB-F900", [switch]$todo)
$env:MUS_OUT = $salida
$env:MUS_LISTA = $lista
$env:MUS_CUADROS = "$cuadros"
$env:MUS_TODO = $(if ($todo) { "1" } else { "0" })
$a = @("-machine", $maquina, "-ext", "Konami_SD-Snatcher_Sound_Cartridge", "-diska", "disk/sds1.dmk", "-script", "tools/omsx_musica.tcl")
Start-Process -FilePath "C:\Program Files\openMSX\openmsx.exe" -ArgumentList $a -WorkingDirectory (Get-Location) -Wait -WindowStyle Minimized
