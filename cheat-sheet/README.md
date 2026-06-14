```sh
podman run --rm \
  -v "$(pwd):/workdir" \
  -w /workdir \
  texlive/texlive:latest \
  pdflatex -jobname=main main.tex
```