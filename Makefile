MAIN=dsacl3-syllabus
TARGETS=$(MAIN).pdf #and more..
#LATEX=pdflatex -shell-escape -interaction=batchmode
LATEX=xelatex -shell-escape #-interaction=batchmode
SOURCES=$(MAIN).tex # more...
FIGURES=
SUBDIRS=
BIBTEX=biber

.PHONY: subdirs all

all: $(MAIN).pdf

subdirs: 
	for dir in $(SUBDIRS); do  $(MAKE) -j 2 -C $$dir;  done

$(MAIN).pdf: $(SOURCES) $(FIGURES)
	$(LATEX) $(MAIN)
#	$(BIBTEX) $(MAIN)
#	test -f $(MAIN).makefile && make -j 2 -f $(MAIN).makefile || echo no $(MAIN).makefile
	$(LATEX) $(MAIN)
	$(LATEX) $(MAIN)

$(MAIN).aux:
	$(LATEX) $(MAIN)

view:
	okular $(MAIN).pdf >/dev/null 2>&1 &

clean:
	rm -f *~ *.aux $(MAIN).bbl $(MAIN).blg $(MAIN).log\
		$(MAIN).pdf $(MAIN).snm $(MAIN).toc $(MAIN).nav $(MAIN).out \
	 	$(MAIN).bcf   missfont.log $(MAIN).run.xml  

dist-clean:
	make clean
	rm -f $(MAIN).bib
