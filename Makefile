# Build all lecture slides:      make            -> NN-topic/tla-plus-NN-topic.pdf
# Build one lecture:             make -C 02-pluscal   (or: cd 02-pluscal && latexmk)
# Build the website:           make site       -> _site/ (published by GitHub Actions)
# Model-check all example specs: make check TLA2TOOLS=/path/to/tla2tools.jar
LECTURES := $(sort $(wildcard [0-9][0-9]-*/ appendix-*/))

.PHONY: all clean check site $(LECTURES)

all: $(LECTURES)

$(LECTURES):
	cd $@ && latexmk -pdf -interaction=nonstopmode -halt-on-error slides.tex

site: all
	tools/build-site.sh _site

check:
	tools/check-specs.sh

clean:
	for d in $(LECTURES); do (cd $$d && latexmk -C slides.tex); done
