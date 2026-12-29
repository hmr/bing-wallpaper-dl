# Wallpaper downloaders
A collection of small scripts to download wallpaper.

## Usage

### Clone
Clone this repository `git clone https://github.com/hmr/bing-wallpaper-dl.git`

### For Bing Wallpaper
- cd to bing directory `cd bing`
- Wallpapers are saved in `output` by default. Use `--output-dir` to choose another directory.
- 1st time execution
    - `./bing-wallpaper-dl_peapix --gallery-all --concurrent-month --ignore-url-check`
- 2nd time execution
    - `./bing-wallpaper-dl_peapix --gallery-all --concurrent-month --auto-resume --ignore-url-check`

## Supported platform
Any unix/linux/macOS with following softwares installed.
- bash
- curl
- `sqlite3` to store and query wallpaper metadata
- `b3sum` to detect duplicate images by their BLAKE3 hashes
- `file` to verify that downloaded files are JPEG images
- sips(macOS only) or identify(ImageMagick)
- GNU grep
- GNU sed
- GNU date(coreutils)

##  Detailed description

### Bing Wallpaper Downloader

By default, this script scans backwards from today through 2010-01-01, inclusive. You can select multiple galleries (countries).

The final `Total downloads` line counts wallpapers saved during this run across all galleries and months. Skipped images and dry runs do not count.

Syntax: `bing-wallpaper-dl_peapix [Options]`

#### Options:

##### --dry-run
Do a Dry-run. This does not make any changes.

##### --auto-resume
Download latest to last downloaded date only.

##### `--start-from YYYY-MM-DD`
Select the year to start scanning backwards. The default is today's date. The downloader currently uses only the year: it starts with the current month for the current year, or December for a past year. For example, `--start-from 2024-06-15` starts with December 2024 when run in a later year.

##### `--end-at YYYY-MM-DD`
Set the exclusive cutoff for the backward scan (default: `2009-12-31`). The default makes January 1, 2010 the earliest day eligible for download. For example, `--end-at 2024-06-15` makes June 16 the earliest eligible day. The downloader infers the day from the entry's position in the monthly gallery, so gaps can affect the cutoff. With `--auto-resume`, the latest date recorded for each gallery overrides `--end-at`.

##### --concurrent-month
Parallel download for months.

##### `--concurrency N`
With `--concurrent-month`, process at most `N` months at the same time. Specify an integer of 1 or greater (default: 4).

##### --gallery-[COUNTRY]
Bing Wallpaper is available in many countries. This option is for selecting them. For example, to select Japan, use `--gallery-jp`. Multiple countries can be specified. `--gallery-all` is equivalent to specifying all countries.
COUNTRY: all, jp, us, uk, au, ca, in, fr, it, de, es, br, cn
[default: all]

##### `--output-dir DIR`
Save wallpapers in `DIR` (default: `output`). Missing directories are created automatically. For example, use `--output-dir "$HOME/Pictures/Bing Wallpapers"`. The database and error log stay in the working directory, so changing the output directory keeps the same download history.

##### --ignore-url-check
By default, the downloader stops scanning the current gallery (or the current month with `--concurrent-month`) when it finds a detail page ID or original image filename already in the database. With `--ignore-url-check`, it skips that image and continues scanning.

##### --hd
Download HD or larger wallpaper only.

##### --hd-plus
Download more-than-HD wallpaper only.

##### --wqhd
Download WQHD or larger wallpaper only.

##### --spc-del
Delete spaces in file name when saving.

##### --spc-hyphen
Replace spaces in file names with hyphens when saving.

##### --spc-under
Replace spaces in file names with underscores when saving.

##### --help
Display this help and exit.
