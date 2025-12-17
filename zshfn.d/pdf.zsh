pdf2a4() {
  if ! command -v gs >/dev/null 2>&1; then
    echo "pdf2a4: Ghostscript (gs) is not installed." >&2
    echo "Install it with: brew install ghostscript" >&2
    return 127
  fi

  if [[ $# -eq 0 ]]; then
    echo "Usage: pdf2a4 file.pdf | pdf2a4 *.pdf" >&2
    return 2
  fi

  local f out
  for f in "$@"; do
    [[ -f "$f" ]] || { echo "pdf2a4: not a file: $f" >&2; continue; }
    [[ "${f:e:l}" == "pdf" ]] || { echo "pdf2a4: not a pdf: $f" >&2; continue; }

    out="${f:h}/${f:t:r}_A4.pdf"  # /path/filename.pdf -> /path/filename_A4.pdf

    gs -sDEVICE=pdfwrite \
       -dCompatibilityLevel=1.4 \
       -dPassThroughJPXImages=false \
       -dAutoFilterColorImages=false \
       -dColorImageFilter=/DCTEncode \
       -dAutoFilterGrayImages=false \
       -dGrayImageFilter=/DCTEncode \
       -dFIXEDMEDIA \
       -dPDFFitPage \
       -sPAPERSIZE=a4 \
       -dNOPAUSE -dBATCH -dQUIET \
       -sOutputFile="$out" \
       "$f" || { echo "pdf2a4: failed to process: $f" >&2; return 1; }

    echo "Wrote: $out"
  done
}
