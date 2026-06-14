.PHONY: compile
compile:
	podman run --rm \
	  -v "$$(pwd):/workdir" \
	  -w /workdir \
	  texlive/texlive:latest \
	  pdflatex -output-directory=cheat-sheet cheat-sheet/main.tex
