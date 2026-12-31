#!/usr/bin/env bash
# Exercise the downloader with two months per gallery and no network requests.
set -eu

script=$(cd "$(dirname "$0")/../bing" && pwd)/bing-wallpaper-dl_peapix
work=$(mktemp -d "${TMPDIR:-/tmp}/bing-total.XXXXXXXX")
trap 'rm -rf -- "$work"' EXIT
cd "$work"
mkdir bin
export PATH="$work/bin:$PATH"

# Each month has one new photo and one missing detail page.
cat > bin/curl <<'EOF'
#!/usr/bin/env bash
url=${!#}
case "$url" in
    */bing/??/2023/??)
        case "$url" in
            */jp/*) gallery=1 ;;
            */us/*) gallery=2 ;;
        esac
        echo "<a class=\"d-block aspect-3/2\" href=\"/bing/$gallery${url##*/}\"></a>"
        echo '<a class="d-block aspect-3/2" href="/bing/404"></a>' ;;
    */bing/404) echo '404!' ;;
    */bing/*)
        id=${url##*/}
        echo "<meta property=\"og:title\" content=\"Photo $id\" />"
        echo "<time datetime=\"2023-${id:1}-01\">"
        echo "<img class=\"gallery-item\" src=\"https://img.peapix.com/$id.jpg\">" ;;
    *.jpg) printf '%s' "$url" > "$4" ;;
    *) exit 1 ;;
esac
EOF
printf '%s\n' '#!/bin/sh' 'echo JPEG' > bin/file
printf '%s\n' '#!/bin/sh' 'echo "sips pixel: 2000"' > bin/sips
chmod +x bin/*

function check_total() {
    local expected=$1
    shift
    bash "$script" --start-from 2023-12-01 --end-at 2023-10-31 \
        --gallery-jp --gallery-us --ignore-url-check "$@" > run.log
    if [[ $(tail -n 1 run.log) != "Total downloads: $expected" ]]; then
        cat run.log
        echo "Expected $expected downloads" >&2
        exit 1
    fi
}

check_total 0 --dry-run
check_total 4 --concurrent-month --concurrency 2
[[ $(sqlite3 bing_wallpaper.sqlite 'SELECT count(*) FROM bing_photos') == 4 ]]
check_total 0
