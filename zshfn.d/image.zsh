heic2jpg() {
  if ! command -v magick >/dev/null 2>&1; then
    echo "heic2jpg: ImageMagick (magick) is not installed." >&2
    echo "Install it with: brew install imagemagick" >&2
    return 127
  fi

  if [[ $# -eq 0 ]]; then
    echo "Usage: heic2jpg file.heic | heic2jpg *.heic" >&2
    return 2
  fi

  local f out
  for f in "$@"; do
    [[ -f "$f" ]] || { echo "heic2jpg: not a file: $f" >&2; continue; }

    # Accept .heic and .heif (case-insensitive)
    case "${f:e:l}" in
      heic|heif) ;;
      *) echo "heic2jpg: not a heic/heif: $f" >&2; continue ;;
    esac

    out="${f:h}/${f:t:r}.jpg"   # /path/filename.heic -> /path/filename.jpg

    magick "$f" -quality 92 "$out" \
      || { echo "heic2jpg: failed to process: $f" >&2; return 1; }

    echo "Wrote: $out"
  done
}
