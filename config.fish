if status is-interactive
    # Commands to run in interactive sessions can go here
end

fish_add_path /nix/var/nix/profiles/default/bin
fish_add_path ~/.nix-profile/bin
fish_add_path ~/.cargo/bin
fish_add_path ~/.local/bin
fish_add_path ~/.local/share/fnm/node-versions/v24.16.0/installation/bin  # pi/node

alias ls "ls -lh"

