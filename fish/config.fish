if status is-interactive
    if not set -q FASTFETCH_SHOWN
        set -gx FASTFETCH_SHOWN 1
        fastfetch
    end
end


set -U fish_greeting

export PATH="$PATH:/home/oasis/.local/bin"
export PATH="$PATH:/home/oasis/.config/waybar/scripts"

oh-my-posh init fish --config ~/.oh-my-posh/themes/tokyonight_storm.omp.json | source

alias n="nvim"
alias ll="ls -la"
alias hr="herdr"
alias ld="lazydocker"
alias lg="lazygit"

# pnpm
set -gx PNPM_HOME '/home/oasis/.local/share/pnpm'
if not string match -q -- "$PNPM_HOME/bin" $PATH
  set -gx PATH "$PNPM_HOME/bin" $PATH
end
# pnpm end

# opencode
fish_add_path /home/oasis/.opencode/bin

# bun
set --export BUN_INSTALL "$HOME/.bun"
set --export PATH $BUN_INSTALL/bin $PATH
