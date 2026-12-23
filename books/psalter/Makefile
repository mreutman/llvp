DIR_TMP := ./tmp
DIR_ORA := ./text/prayers

TXT2TEX := ./scripts/txt2tex

define fntxt2tex
    $(eval $@_FILENAME = $(1))
    $(eval $@_CMDARGS  = $(2))
    $(TXT2TEX) $($@_CMDARGS) $(DIR_ORA)/$($@_FILENAME).txt \
        > $(DIR_TMP)/$($@_FILENAME).tex
endef

all: latex pdf

latex:
	mkdir -p $(DIR_TMP)

	$(call fntxt2tex, alma-redemptoris-mater, )
	$(call fntxt2tex, ave-maria, -a)
	$(call fntxt2tex, ave-regina-coelorum, )
	$(call fntxt2tex, axion-estin, )
	$(call fntxt2tex, domine-miserere, )
	$(call fntxt2tex, gloria-in-excelsis-deo, -a)
	$(call fntxt2tex, gloria-tibi, )
	$(call fntxt2tex, gloria-patri, -a)
	$(call fntxt2tex, labia-mea-aperies, )
	$(call fntxt2tex, pater-noster, -a)
	$(call fntxt2tex, per-orationes-sanctorum-patrum, -a)
	$(call fntxt2tex, regina-coeli, )
	$(call fntxt2tex, rex-coelestis, )
	$(call fntxt2tex, sanctus, )
	$(call fntxt2tex, sanctissima-trinitas, )
	$(call fntxt2tex, salve-regina, )
	$(call fntxt2tex, symbolum-fidei-1, )
	$(call fntxt2tex, symbolum-fidei-2, )
	$(call fntxt2tex, symbolum-fidei-3, )
	$(call fntxt2tex, symbolum-fidei-4, -a)
	$(call fntxt2tex, venite-adoremus-deum-1, )
	$(call fntxt2tex, venite-adoremus-deum-2, )
	$(call fntxt2tex, venite-adoremus-deum-3, )

	./text/psalmi/generate-tex-psalmi.py > $(DIR_TMP)/psalmi.tex
	#./text/cantica/generate-tex-cantica.py 1 9 > $(DIR_TMP)/cantica-major.tex
	#./text/cantica/generate-tex-cantica.py 10  > $(DIR_TMP)/cantica-minor.tex

pdf:
	xelatex -halt-on-error -shell-escape ./psalter.tex

clean:
	rm -rfv tmp
	rm -fv psalter.aux
	rm -fv psalter.log
	rm -fv psalter.pdf
	rm -fv psalter.log
