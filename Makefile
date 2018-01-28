PROJECT:=Article
CURRENT_BRANCH=master
IMAGE_DIR := images
WIKI_URL := https://github.com/alecthegeek/doc-api-old-skool/wiki

.SUFFIXES:
.PHONY: clean all wc pdf html plain pmd wiki preview publish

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

PANDOC_FLAGS := --number-sections --standalone -f markdown+startnum+smart+yaml_metadata_block --filter pandoc-fignos
PANDOC_MD_FLAGS := $(PANDOC_FLAGS) -t gfm --template=_template.markdown
DOCUMENTCLASS := article
PANDOC_PDF_FLAGS := $(PANDOC_FLAGS) -V documentclass=$(DOCUMENTCLASS) --toc --resource-path=$(IMAGE_DIR)
PANDOC_WORD_FLAGS := $(PANDOC_FLAGS) -V documentclass=$(DOCUMENTCLASS) --resource-path=$(IMAGE_DIR)  --reference-doc=custom-reference.docx --toc

THISMAKEFILE := $(lastword $(MAKEFILE_LIST))

IMAGES := images/toolsInUse2PDF.png images/toolsInUse2GitHub.png images/sequence.png

pdf: $(PROJECT).pdf $(IMAGES) $(THISMAKEFILE) # Default target
all: pdf html

html: $(PROJECT).html $(IMAGES) $(THISMAKEFILE)
pmd: article/$(PROJECT).pmd $(IMAGES) $(THISMAKEFILE)
plain: $(PROJECT).txt $(IMAGES) $(THISMAKEFILE)
word: $(PROJECT).docx $(IMAGES) $(THISMAKEFILE)
wiki: article/$(PROJECT).md article/_Sidebar.md
publish: wiki


publish:
	git commit -m "About to publish"
	git push

clean:
	@-rm -vf $(PROJECT).{pdf,html,pmd,docx} article/$(PROJECT).md images/toolsInUse2PDF.png images/toolsInUse2GitHub.png

article/$(PROJECT).pmd: $(IMAGES) $(THISMAKEFILE)

# Create a Pandoc markdown file by running m4
article/%.pmd: article/%.m4 $(THISMAKEFILE)
	m4 -P $< > $@

images/%.png: images/%.gv images/commonProcess.gv $(THISMAKEFILE)
	m4 -P $< | dot -Tpng -o $@
	git add $@
	-git commit -m "Make committed $@"

images/%.png: images/%.plantuml $(THISMAKEFILE)l
	plantuml -tpng $<
	git add $@
	-git commit -m "Make committed $@"

wc: article/$(PROJECT).pmd
	@echo Word count: $$(pandoc $(PANDOC_FLAGS) -t plain  $< | wc -w)

$(PROJECT).docx: article/$(PROJECT).pmd $(IMAGES) $(THISMAKEFILE)
	pandoc $(PANDOC_WORD_FLAGS) $< -o $@

$(PROJECT).txt: article/$(PROJECT).pmd $(THISMAKEFILE)
	pandoc $(PANDOC_FLAGS) -t plain $< -o $@

# Create a PDF from Pandoc Markdown file
$(PROJECT).pdf: article/$(PROJECT).pmd $(IMAGES) $(THISMAKEFILE) 
	pandoc $(PANDOC_PDF_FLAGS) $< -o $@

$(PROJECT).html: article/$(PROJECT).pmd $(IMAGES) $(THISMAKEFILE)
	pandoc $(PANDOC_FLAGS) $< -o $@




# Create a GitHub markdown file by running Pandoc
article/$(PROJECT).md: article/$(PROJECT).pmd  $(IMAGES) _template.markdown $(THISMAKEFILE)
	# Fix the image links
	sed -Ee 's|^(!\[[^]]+\]\()|\1$(WIKI_URL)/$(IMAGE_DIR)/|' $< | \
	pandoc $(PANDOC_MD_FLAGS) -o $@
	git add $@

# If main artcle updated regen the TOC
article/_Sidebar.md: article/$(PROJECT).md
	gh-md-toc $< > $@
	git add $@

preview: wiki
	-git commit -m "Committed for preview"
	ps -u $(USER) | awk '/$(GOLLUM)/ {print("kill " $$2)}'; \
	gollum --ref $(CURRENT_BRANCH) > /tmp/gollum.log 2>&1 & \
	echo Starting gollum; \
	sleep 4; \
	$(OPEN) http://localhost:4567/

