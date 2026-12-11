#!/bin/sh
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

export HOME="${HOME:-/home/retrofw}"
export XDG_CONFIG_HOME="${HOME}/.config"
export XDG_DATA_HOME="${HOME}/.local/share"
mkdir -p "${XDG_CONFIG_HOME}/fheroes2" "${XDG_DATA_HOME}/fheroes2"

# Auto-discover HoMM2 data folder (prefer full Gold install with anim/music first)
find_homm2_dir() {
    for d in \
        "/home/retrofw/.fheroes2" \
        "/media/RETROFW/.fheroes2" \
        "/home/retrofw/games/fheroes2" \
        "/media/RETROFW/games/fheroes2" \
        "/home/retrofw/roms/fheroes2" \
        "/media/RETROFW/roms/fheroes2" \
        "${XDG_DATA_HOME}/fheroes2"
    do
        if [ -d "$d" ]; then
            for sub in data DATA Data .; do
                if [ -f "$d/$sub/HEROES2.AGG" ] || [ -f "$d/$sub/heroes2.agg" ] || [ -f "$d/$sub/Heroes2.agg" ]; then
                    echo "$d"
                    return 0
                fi
            done
        fi
    done
    return 1
}

DATA_DIR="$(find_homm2_dir)"
if [ -n "$DATA_DIR" ]; then
    export FHEROES2_DATA="$DATA_DIR"
fi

# Run from OPK dir so bundled files/data/resurrection.h2d, files/timidity/, and maps/ are always found
cd "$SCRIPT_DIR" || true
exec "$SCRIPT_DIR/fheroes2" "$@"
