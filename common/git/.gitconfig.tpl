[core]
    editor = vim

[user]
    email = ${GIT_EMAIL}
    name = ${GIT_NAME}

[github]
    user = ${GITHUB_USER}

[init]
    defaultBranch = master

[color]
    ui = auto

[credential]
    helper = osxkeychain

[core]
    pager = delta

[interactive]
    diffFilter = delta --color-only

[delta]
    navigate = true    # Use n and N to jump between file diffs
    light = false      # Set to true if you use a light terminal theme
    side-by-side = true # Display old and new code in two columns
    line-numbers = true # Show line numbers columns

[merge]
    conflictStyle = zdiff3
