# Makefile for managing ``Lessons In Industrial Instrumentation'' textbook

SRC = liii.latex

VERSION = liii_2v32

# Generates PostScript and PDF output
liii.pdf: $(SRC)
	make liii.ind
	dvips -Ppdf -o liii.ps liii.dvi
	ps2pdf liii.ps liii.pdf
#	ps2pdf -dPermissions=0 liii.ps liii.pdf
#	ps2pdf -dPDFSETTINGS=/ebook liii.ps liii.pdf
#	ps2pdf -dPDFSETTINGS=/printer liii.ps liii.pdf
#	rm -f liii.ps

# Generates DVI output using LaTeX, without creating PostScript or PDF output files
liii.dvi: $(SRC)
	latex liii.latex

# Generates DVI output using LaTeX, complete with index entries, cross-references, etc.
liii.ind: $(SRC)
	latex liii.latex
	makeindex liii.idx
	latex liii.latex

# Generates gzipped .tar file containing all the source files necessary to build the book
archive: $(SRC)
	tar cvf liii.tar liii.latex *eps *jpg *bmp *png *lps liii.pdf Makefile
	gzip liii.tar

# Generates a complete ".tar.gz" archive of a public release version, source files and PDF output.
# You should change the version filename below before executing this Make option!

archive_public: $(SRC)
	make liii.pdf
	cp -v liii.latex $(VERSION).latex
	cp -v liii.pdf $(VERSION).pdf
	tar cvf $(VERSION).tar $(VERSION).latex *eps *jpg *bmp *png *lps $(VERSION).pdf Makefile
	gzip -f $(VERSION).tar
	cp -v $(VERSION).tar.gz /home/tony/sinst/new/book
	cp -v $(VERSION).tar.gz liii.tar.gz
	cp -v liii.tar.gz /home/tony/sinst/new/book



