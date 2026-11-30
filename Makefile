# SD Snatcher (Konami, 1990, MSX2 + cartucho de sonido) - desensamblado de los tres discos
#
# Los volcados (disk/*.dmk y disk/sdsave.dsk) no se distribuyen; `make comprueba` verifica su sha1.
# Orden: sacar los sectores de los .dmk (tools/dmk.py) -> cortar los modulos de codigo
# (tools/modulos.py) -> trazar todos a la vez (tools/cruce.py) -> listado de cada modulo
# (tools/mkasm.py) -> cada listado reensambla a sus bytes y con ellos salen los tres .dmk enteros por sha1
# (make verify; tools/rehace.py).

PY       = python
SRC      = src
WORK     = work
TITULO   = SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB

MODULOS  = $(shell $(PY) tools/modulos.py nombres)

all: listado verify test

comprueba:
	@cd disk && sha1sum -c SHA1SUMS

discos: $(WORK)/sds1.dsk $(WORK)/sds2.dsk $(WORK)/sds3.dsk
$(WORK)/sds%.dsk: disk/sds%.dmk tools/dmk.py
	@mkdir -p $(WORK)
	$(PY) tools/dmk.py $< --dsk $@

trace: $(WORK)/.trazado
$(WORK)/.trazado: discos tools/cruce.py tools/modulos.py tools/z80trace.py \
                  $(wildcard $(SRC)/*.nocode) $(wildcard $(SRC)/*.entries) $(wildcard $(SRC)/*.vistas)
	$(PY) tools/cruce.py
	@touch $@
$(foreach m,$(MODULOS),$(WORK)/$(m).trace.json $(WORK)/$(m).bin): $(WORK)/.trazado ;

define REGLA_LISTADO
$(SRC)/sds_$(1).asm: $(WORK)/$(1).trace.json $(SRC)/$(1).notes tools/mkasm.py
	$(PY) tools/mkasm.py $(WORK)/$(1).bin `$(PY) tools/modulos.py org $(1)` $(WORK)/$(1).trace.json \
	        $(SRC)/$(1).notes tools/msx.sym $(SRC)/sds_$(1).asm \
	        "$(TITULO) - $(1) (se ejecuta en `$(PY) tools/modulos.py org $(1)`)"
endef
$(foreach m,$(MODULOS),$(eval $(call REGLA_LISTADO,$(m))))

listado: $(foreach m,$(MODULOS),$(SRC)/sds_$(m).asm)

# Cada modulo reensambla a sus bytes exactos.
verify: listado
	@for m in $(MODULOS); do \
	  sh tools/verify_build.sh $(SRC)/sds_$$m.asm $(WORK)/$$m.bin \
	     `$(PY) tools/modulos.py org $$m` $(WORK)/$$m.out.bin > $(WORK)/verify_$$m.log 2>&1 \
	     || { cat $(WORK)/verify_$$m.log; exit 1; }; \
	done
	@echo "OK: los $(words $(MODULOS)) modulos reensamblan byte a byte"
	@$(PY) tools/rehace.py

# los bloques de datos de las salas y de las tablas de enemigos (tools/formatos.py), los argumentos de las llamadas a la biblioteca (src/argumentos.txt) y los accesos a variables con nombre
# (src/variables.txt) a las notas, y los listados otra vez
notas:
	$(PY) tools/formatos.py notas
	$(PY) tools/argumentos.py
	$(PY) tools/vdp_notas.py
	$(PY) tools/variables.py
	$(MAKE) listado

densidad:
	@for m in $(MODULOS); do \
	  echo "-- $$m"; $(PY) tools/densidad.py $(SRC)/sds_$$m.asm | tail -2; \
	done

test:
	@$(PY) -m unittest discover -s tests -v

clean:
	rm -f $(WORK)/.trazado $(WORK)/*.trace.json $(WORK)/*.blocks $(WORK)/*.out.bin $(WORK)/verify_*.log

JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll

web:
	$(PY) tools/musica_web.py
	$(PY) tools/mapas_web.py
	$(PY) tools/mapas_pagina.py
	$(PY) tools/textos_web.py pagina
	$(PY) tools/escenas_web.py pagina
	$(PY) tools/jekyll.py docs
	$(PY) tools/make_web.py docs/imagenes docs/index.html en
	$(PY) tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	$(PY) tools/check_enlaces.py $(WORK)/_site

.PHONY: web all comprueba discos trace listado notas verify densidad test clean
