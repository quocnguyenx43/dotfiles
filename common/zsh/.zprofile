# StableBar gets its own yabai, which keeps the window icons in a fixed order.
# Here and not in .zshenv: /etc/zprofile puts Homebrew first after .zshenv runs.
[[ $__CFBundleIdentifier != org.stablebar.app ]] || path=(~/.config/stablebar/bin $path)
