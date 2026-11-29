# omsx_musica.tcl - lo que el controlador de sonido de SD Snatcher escribe de verdad en el PSG y en el SCC+,
# para cotejarlo con tools/musicas.py (el mismo controlador ejecutado fuera del emulador).
#
# $MUS_OUT: el fichero de salida. $MUS_LISTA: "numero fichero numero fichero ..." (numero en decimal; fichero:
# un .bin de 8 KB que se escribe en el banco 11 de la RAM del cartucho antes de pedirla, o "-").
# $MUS_CUADROS: cuadros por musica.
# En la salida: M (los canales del controlador, banco 8 0x4000-0x43FF) y D (0xDD00-0xDD2F) antes de pedir,
# F (un cuadro del controlador, 0x4406), S n (se pide n), P n (alguien llama a 0x4403 con A = n), W r v (PSG), C o v (SCC+, 0xB800 + o).
# Como se pide: en la entrada de un cuadro (0x4406, con los bancos 8-11 puestos: el byte 0xC3 de su jp) se mete
# una llamada a 0x4403 con A = n que vuelve a 0x4406.
set OUT $::env(MUS_OUT)
set ::lista $::env(MUS_LISTA)
set ::por [expr {$::env(MUS_CUADROS)}]
set RAM "Konami SD-Snatcher SCC+ Cartridge RAM"
set ::log {}
set ::reg 0
set ::nf 0
set ::falta -1
set ::salta 0
set ::espera 600
# $MUS_TODO = 1: tambien E (canales y 0xDD00 al empezar cada cuadro), para buscar estado oculto
set ::todo [expr {[info exists ::env(MUS_TODO)] && $::env(MUS_TODO) eq "1"}]
debug set_watchpoint write_io 0xA0 {} { set ::reg [expr {$::wp_last_value & 0x0F}] }
# solo lo que escribe el controlador (PC en el banco 8): el juego toca el PSG tambien por su cuenta
proc del_controlador {} { set pc [reg PC]; expr {$pc >= 0x4400 && $pc < 0x6000} }
debug set_watchpoint write_io 0xA1 {} { if {$::falta >= 0 && [del_controlador]} { lappend ::log "W $::reg $::wp_last_value" } }
debug set_watchpoint write_mem {0xB800 0xB8AF} {} {
    if {$::falta >= 0} { lappend ::log "C [expr {$::wp_last_address - 0xB800}] $::wp_last_value" }
}
# P n: una peticion a 0x4403 (la nuestra o una del propio juego mientras se mide)
debug set_bp 0x4403 {[debug read memory 0x4403] == 0xC3} { if {$::falta >= 0} { lappend ::log "P [reg A]" } }
proc guarda {} {
    set g [open $::OUT w]
    puts $g [join $::log "\n"]
    close $g
    exit
}
proc hex {d a n} {
    set m ""
    for {set i 0} {$i < $n} {incr i} { append m [format "%02X" [debug read $d [expr {$a + $i}]]] }
    return $m
}
proc pide {n f} {
    lappend ::log "M [hex $::RAM 0 0x400]"
    lappend ::log "D [hex memory 0xDD00 0x30]"
    if {$f ne "-"} {
        set h [open $f rb]; set b [read $h]; close $h
        debug write_block $::RAM 0x6000 $b
    }
    set sp [reg SP]
    set sp [expr {$sp - 2}]
    debug write memory $sp [expr {0x4406 & 0xFF}]
    debug write memory [expr {$sp + 1}] [expr {0x4406 >> 8}]
    reg SP $sp
    reg A $n
    reg PC 0x4403
    set ::salta 1
    lappend ::log "S $n"
}
debug set_bp 0x4406 {[debug read memory 0x4406] == 0xC3} {
    if {$::salta} { set ::salta 0 } else {
        incr ::nf
        if {$::falta >= 0} {
            lappend ::log "F"
            if {$::todo} { lappend ::log "E [hex $::RAM 0 0x400] [hex memory 0xDD00 0x30]" }
        }
        if {$::espera > 0} { incr ::espera -1 } elseif {$::falta <= 0} {
            if {[llength $::lista] == 0} { guarda }
            lassign $::lista n f
            set ::lista [lrange $::lista 2 end]
            set ::falta $::por
            pide $n $f
        } else { incr ::falta -1 }
    }
}
set throttle off
after time 3600 guarda
