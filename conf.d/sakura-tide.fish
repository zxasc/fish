# Sakura theme for Tide, ported from sakura.nvim
# https://github.com/anAcc22/sakura.nvim
#
# Usage: Add to your ~/.config/fish/config.fish:
#   sakura_tide light  # or dark

function sakura_tide --description "Apply Sakura theme variant for Tide"
    set -l variant $argv[1]
    test -z "$variant" && set variant dark

    set -l dir (status dirname)/sakura-tide

    switch $variant
        case dark
            source $dir/sakura.fish
        case light
            source $dir/sakura-light.fish
        case '*'
            echo "sakura-tide: unknown variant '$variant' (use dark or light)" >&2
            return 1
    end
end
