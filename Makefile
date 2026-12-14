# make          build both PDFs
# make public   latest.pdf: public contact details only (same as the CI build)
# make private  curr.pdf: adds the email and phone from private.tex
# make clean    remove build output

LATEXMK = latexmk -pdf -interaction=nonstopmode -halt-on-error -outdir=build

all: public private

public:
	$(LATEXMK) latest.tex
	cp build/latest.pdf latest.pdf

private:
	@test -f private.tex || { echo "private.tex is missing; see README"; exit 1; }
	$(LATEXMK) -jobname=curr -usepretex='\def\private{}' latest.tex
	cp build/curr.pdf curr.pdf

clean:
	rm -rf build
	rm -f *.aux *.fdb_latexmk *.fls *.log *.out *.synctex.gz

.PHONY: all public private clean
