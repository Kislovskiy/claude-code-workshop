.PHONY: compile
compile:
	podman run --rm \
	  -v "$$(pwd):/workdir" \
	  -w /workdir \
	  -e TEXINPUTS=./cheat-sheet: \
	  texlive/texlive:latest \
	  pdflatex -output-directory=cheat-sheet cheat-sheet/main.tex

.PHONY: compileHarness
compileHarness:
	podman run --rm \
	  -v "$$(pwd):/workdir" \
	  -w /workdir \
	  -e TEXINPUTS=./cheat-sheet: \
	  texlive/texlive:latest \
	  pdflatex -output-directory=cheat-sheet cheat-sheet/harness.tex
