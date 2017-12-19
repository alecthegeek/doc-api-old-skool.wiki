PROJECT:=LCA2018
CURRENT_BRANCH=master

.SUFFIXES:
.PHONY: clean all wc pdf html plain pmd wiki preview

ifeq ("$(OS)","Windows_NT")  # from env
  ${error Windows not supported}
else
  UNAME_O := ${shell uname -o}
  ifneq (,${findstring Linux,$(UNAME_O)})
		GOLLUM:=[g]ollum
    OPEN:=/usr/bin/xdg-open
  else ifneq (,${findstring Darwin,$(UNAME_O)})
		GOLLUM:=[p]uma  # Different name on macOS
    OPEN:=/usr/bin/open
  else
    ${error $(UNAME_O) not supported}
  endif
endif

FREEPLANE_2_PNG:=/Applications/Freeplane.app/Contents/Java/freeplane.sh -S -XExport2png_on_selected_node
PANDOC_FLAGS:=--number-sections -s -f markdown+startnum+smart

THISMAKEFILE:=$(lastword $(MAKEFILE_LIST))

DOCUMENTCLASS:=article

IMAGES:=images/$(PROJECT).png images/toolsInUse2PDF.png images/toolsInUse2GitHub.png

pdf: $(PROJECT).pdf # Default target
all: pdf html

html: $(PROJECT).html $(IMAGES) $(THISMAKEFILE)
pmd: $(PROJECT).pmd $(IMAGES) $(THISMAKEFILE)
plain: $(PROJECT).txt $(IMAGES) $(THISMAKEFILE)
word: $(PROJECT).docx $(IMAGES) $(THISMAKEFILE)
wiki: Home.md tools.md $(IMAGES) $(THISMAKEFILE) #TODO

clean:
	@-rm -vf $(PROJECT).{pdf,html,pmd,docx} tools.md Home.md $(IMAGES)


$(PROJECT).pmd: $(IMAGES) $(THISMAKEFILE)

# Create a Pandoc markdown file by running m4
%.pmd: %.m4 $(THISMAKEFILE)
	m4 -P $< > $@

images/$(PROJECT).png: ../filerepo/$(PROJECT).mm
	-mkdir $(@D)
	$(FREEPLANE_2_PNG) $<
	mv $(basename $<).png $@

images/%.png: images/%.gv
	dot -Tpng $< -o $@
	git add $@
	-git commit -m "Make committed $@"

images/%.png: images/%.plantuml
	plantuml -tpng $<
	git add $@
	-git commit -m "Make committed $@"

wc: $(PROJECT).pmd
	@echo Word count: $$(pandoc $(PANDOC_FLAGS) -t plain  $< | wc -w)

%.docx: %.pmd $(IMAGES) $(THISMAKEFILE)
	pandoc $(PANDOC_FLAGS) $< -o $@

%.txt: %.pmd $(THISMAKEFILE)
	pandoc $(PANDOC_FLAGS) -t plain $< -o $@

# Create a PDF from one of more Makrdown files
%.pdf: tools.pmd Home.md $(IMAGES) $(THISMAKEFILE) 
	pandoc $(PANDOC_FLAGS) -V documentclass=$(DOCUMENTCLASS) --toc Home.md tools.pmd -o $@

%.html: %.pmd $(IMAGES) $(THISMAKEFILE)
	pandoc $(PANDOC_FLAGS) $< -o $@

%.md: %.pmd $(THISMAKEFILE)
	pandoc $(PANDOC_FLAGS) $< -o $@
	git add $@
	-git commit -m "Make committed $@"

preview: wiki
	ps -u $(USER) | awk '/$(GOLLUM)/ {print("kill " $$2)}'; \
	gollum --ref $(CURRENT_BRANCH) > /tmp/gollum.log 2>&1 & \
	echo Starting gollum; \
	sleep 5; \
	$(OPEN) http://localhost:4567/

