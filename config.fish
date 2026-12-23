if status is-interactive
    # Commands to run in interactive sessions can go here
end

set -gx EDITOR vim
set -gx VISUAL vim

fish_add_path /nix/var/nix/profiles/default/bin
fish_add_path ~/.nix-profile/bin
fish_add_path ~/.cargo/bin
fish_add_path ~/.local/bin
fish_add_path ~/.local/share/fnm/node-versions/v24.16.0/installation/bin  # pi/node

# WSL specific
fish_add_path /opt/nvim-linux-x86_64/bin
fish_add_path /home/nikitaivanov/.nvm/versions/node/v24.18.0/bin

fish_vi_key_bindings
set fish_cursor_insert block  # keep insert mode with block cursor

set -gx SHELL /Users/nivanov/.nix-profile/bin/fish

alias ls "ls -lh"
alias locount /Users/nivanov/code/rust/locount/target/release/locount
alias gram /Users/nivanov/code/rust/gram/target/release/gram
alias neovide /Users/nivanov/code/rust/neovide/target/release/neovide
alias dua /Users/nivanov/code/rust/dua-cli/target/release/dua
