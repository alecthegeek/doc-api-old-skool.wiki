PROJECT:=lca2018
CURRENT_BRANCH=master

.SUFFIXES:
.PHONY: clean all wc pdf html plain pmd wiki preview

ifeq ("$(OS)","Windows_NT")  # from env
  ${error Windows not supported}
else
  UNAME_O := ${shell uname -s}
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

PANDOC_FLAGS:=--number-sections --standalone -f markdown+startnum+smart+yaml_metadata_block --filter pandoc-fignos
PANDOC_MD_FLAGS:=$(PANDOC_FLAGS) -t gfm --template=template.markdown
DOCUMENTCLASS:=article
PANDOC_PDF_FLAGS:=$(PANDOC_FLAGS) -V documentclass=$(DOCUMENTCLASS) --toc

THISMAKEFILE:=$(lastword $(MAKEFILE_LIST))

IMAGES:=images/$(PROJECT).png images/toolsInUse2PDF.png images/toolsInUse2GitHub.png images/sequence.png

pdf: $(PROJECT).pdf $(IMAGES) $(THISMAKEFILE) # Default target
all: pdf html

html: $(PROJECT).html $(IMAGES) $(THISMAKEFILE)
pmd: $(PROJECT).pmd $(IMAGES) $(THISMAKEFILE)
plain: $(PROJECT).txt $(IMAGES) $(THISMAKEFILE)
word: $(PROJECT).docx $(IMAGES) $(THISMAKEFILE)
wiki: Home.md

clean:
	@-rm -vf $(PROJECT).{pdf,html,pmd,docx} Home.md images/toolsInUse2PDF.png images/toolsInUse2GitHub.png

$(PROJECT).pmd: $(IMAGES) $(THISMAKEFILE)

# Create a Pandoc markdown file by running m4
%.pmd: %.m4 $(THISMAKEFILE)
	m4 -P $< > $@

images/$(PROJECT).png: ../filerepo/$(PROJECT).mm
	-mkdir $(@D)
	$(FREEPLANE_2_PNG) $<
	mv $(basename $<).png $@

images/%.png: images/%.gv images/commonProcess.gv $(THISMAKEFILE)
	m4 -P $< | dot -Tpng -o $@
	git add $@
	-git commit -m "Make committed $@"

images/%.png: images/%.plantuml
	plantuml -tpng $<
	git add $@
	-git commit -m "Make committed $@"

wc: $(PROJECT).pmd
	@echo Word count: $$(pandoc $(PANDOC_FLAGS) -t plain  $< | wc -w)

$(PROJECT).docx: $(PROJECT).pmd $(IMAGES) $(THISMAKEFILE)
	pandoc $(PANDOC_FLAGS) --toc $< -o $@

$(PROJECT).txt: $(PROJECT).pmd $(THISMAKEFILE)
	pandoc $(PANDOC_FLAGS) -t plain $< -o $@

# Create a PDF from Pandoc Markdown file
$(PROJECT).pdf: $(PROJECT).pmd $(IMAGES) $(THISMAKEFILE) 
	pandoc $(PANDOC_PDF_FLAGS) $< -o $@

$(PROJECT).html: $(PROJECT).pmd $(IMAGES) $(THISMAKEFILE)
	pandoc $(PANDOC_FLAGS) $< -o $@

# Create a GitHub markdown file by running Pandoc. Then create TOC.
Home.md: $(PROJECT).pmd  $(IMAGES) template.markdown $(THISMAKEFILE)
	pandoc $(PANDOC_MD_FLAGS) -o $@ $<
	gh-md-toc $@ > _Sidebar.md
	git add $@ _Sidebar.md
	-git commit -m "Make committed $@ and TOC file"

preview: wiki
	ps -u $(USER) | awk '/$(GOLLUM)/ {print("kill " $$2)}'; \
	gollum --ref $(CURRENT_BRANCH) > /tmp/gollum.log 2>&1 & \
	echo Starting gollum; \
	sleep 4; \
	$(OPEN) http://localhost:4567/

