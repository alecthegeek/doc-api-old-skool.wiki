PROJECT:=LCA2018

.SUFFIXES:
.PHONY: clean all wc pdf html plain pmd wiki preview

${info $(OS)}

ifeq ($(OS),Windows_NT)
	${error Windows not supported}
else
	UNAME_S:=$(shell uname -o)
	ifeq ("$(UNAME_S)","GNU/Linux")
		OPEN:=/usr/bin/xdg-open
	endif
	ifeq ($(UNAME_S),"Darwin")
		OPEN:=/usr/bin/open
	endif
endif

${info UNAME_S $(UNAME_S)}
${info OPEN $(OPEN)}

FREEPLANE_2_PNG:=/Applications/Freeplane.app/Contents/Java/freeplane.sh -S -XExport2png_on_selected_node


PANDOC_FLAGS:=--number-sections -s -f markdown+startnum+smart

THISMAKEFILE:=$(lastword $(MAKEFILE_LIST))

DOCUMENTCLASS:=article

IMAGES:=images/$(PROJECT).png

pdf: $(PROJECT).pdf # Default target
all: pdf html

html: $(PROJECT).html
pmd: $(PROJECT).pmd
plain: $(PROJECT).txt
word: $(PROJECT).docx
wiki: Home.md  Tools.md#TODO

clean:
	@-rm -vf $(PROJECT).{pdf,html,pmd,docx} Tools.md Home.md $(IMAGES)

%.pmd: %.m4 $(THISMAKEFILE)
	m4 -P $< > $@

images/$(PROJECT).png: ../filerepo/$(PROJECT).mm
	-mkdir $(@D)
	$(FREEPLANE_2_PNG) $<
	mv $(basename $<).png $@

%.png: %.plantuml
	plantuml -tpng $<

wc: $(PROJECT).pmd
	@echo Word count: $$(pandoc $(PANDOC_FLAGS) -t plain  $< | wc -w)

%.docx: %.pmd $(IMAGES) $(THISMAKEFILE)
	pandoc $(PANDOC_FLAGS) $< -o $@

%.txt: %.pmd $(THISMAKEFILE)
	pandoc $(PANDOC_FLAGS) -t plain $< -o $@

%.pdf: %.pmd $(IMAGES) $(THISMAKEFILE)
	pandoc $(PANDOC_FLAGS) -V documentclass=$(DOCUMENTCLASS) --toc $< -o $@

%.html: %.pmd $(IMAGES) $(THISMAKEFILE)
	pandoc $(PANDOC_FLAGS) $< -o $@

%.md: %.pmd $(THISMAKEFILE)
	pandoc $(PANDOC_FLAGS) $< -o $@

preview: wiki
	if ps -u $(LOGNAME) | grep '[r]uby .*[g]ollum' ; then \
		echo gollum aleady running, please shut it down or refresh the preview page; \
	else \
		gollum --ref $(CURRENT_BRANCH) > /tmp/gollum.log 2>&1 & \
		echo Starting gollum; \
		sleep 5; \
		$(OPEN) http://localhost:4567/ ; \
	fi

