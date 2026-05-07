# Rosé Pine theme for Tide
# https://github.com/rose-pine/tide
#
# Usage: Add to your ~/.config/fish/config.fish:
#   rose_pine_tide main  # or moon, dawn

function rose_pine_tide --description "Apply Rosé Pine theme variant for Tide"
    set -l variant $argv[1]
    test -z "$variant" && set variant main

    set -l dir (status dirname)/rose-pine-tide

    switch $variant
        case main
            source $dir/rose-pine.fish
        case moon
            source $dir/rose-pine-moon.fish
        case dawn
            source $dir/rose-pine-dawn.fish
        case '*'
            echo "rose-pine-tide: unknown variant '$variant' (use main, moon, or dawn)" >&2
            return 1
    end
end
