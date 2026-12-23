function nv --description "Open Neovide in target directory/file or current directory"
    set -l target (test (count $argv) -gt 0; and echo $argv[1]; or pwd)
    set -l abs (path resolve $target 2>/dev/null)
    if not test -e $abs
        echo "nv: path not found: $target" >&2
        return 1
    end

    set -l dir $abs
    set -l extra
    if test -f $abs
        set dir (path dirname $abs)
        set extra $abs
    end

    if set -q WSL_DISTRO_NAME
        set -l neovide "/mnt/c/Users/$USER/AppData/Local/Programs/Neovide/neovide.exe"
        if not test -x $neovide
            set -l win_user (cmd.exe /c "echo %USERNAME%" 2>/dev/null | string trim)
            set neovide "/mnt/c/Users/$win_user/AppData/Local/Programs/Neovide/neovide.exe"
        end
        if not test -x $neovide
            echo "nv: neovide.exe not found at $neovide" >&2
            return 1
        end
        $neovide --wsl --chdir (wslpath -w $dir) $extra >/dev/null 2>&1 &
        disown
    else if type -q neovide
        neovide --fork --chdir $dir $extra
    else
        echo "nv: neovide not found" >&2
        return 1
    end
end
