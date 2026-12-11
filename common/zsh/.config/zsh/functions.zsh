# Determine the size of a directory
function size() {
    local arg=-sh;
    du -b /dev/null > /dev/null 2>&1 && arg=-sbh;
    if [[ -n "$@" ]]; then
        du $arg -- "$@";
    else
        du $arg .[^.]* ./*;
    fi;
}

# List everything under ~/.agents (instructions, rules, skills, commands, hooks, plugins, agents)
agls() {
    local root="$HOME/.agents" kind entry name desc branch
    local b=$'\e[1m' c=$'\e[36m' d=$'\e[2m' g=$'\e[32m' r=$'\e[0m'
    local -a entries
    [[ -d "$root" ]] || { echo "missing: $root"; return 1; }
    echo "${b}~/.agents${r}"
    echo
    for kind in AGENTS.md rules skills commands hooks plugins agents; do
        [[ -e "$root/$kind" ]] || continue
        if [[ -f "$root/$kind" ]]; then
            echo "${b}${c}${kind}${r}"
            continue
        fi
        entries=("$root/$kind"/*(N))
        echo "\n${b}${c}${kind}${r} ${d}(${#entries})${r}"
        for entry in $entries; do
            name=${entry:t}
            branch="├─"
            [[ $entry == $entries[-1] ]] && branch="└─"
            desc=""
            if [[ -f "$entry/SKILL.md" ]]; then
                desc=$(awk '
                    found { sub(/^[ \t]+/, ""); print; exit }
                    /^description:/ {
                        sub(/^description:[ \t]*"?/, ""); sub(/"$/, "")
                        if ($0 ~ /^[>|][-+]?$/) { found = 1; next }
                        print; exit
                    }' "$entry/SKILL.md" | cut -c1-70)
                [[ -n $desc ]] && desc="${d}${desc}${r}"
            fi
            printf "  %s %s%-38s%s %s\n" "$branch" "$g" "$name" "$r" "$desc"
        done
    done
}

# List my own aliases and functions from ~/.config/zsh/*.zsh (duplicates flagged)
help() {
    local b=$'\e[1m' c=$'\e[36m' d=$'\e[2m' g=$'\e[32m' y=$'\e[33m' x=$'\e[31m' r=$'\e[0m'
    local -a files=("$HOME/.config/zsh"/*.zsh(N))
    awk -v b="$b" -v c="$c" -v d="$d" -v g="$g" -v y="$y" -v x="$x" -v r="$r" -v home="$HOME" '
        function section() {
            s = FILENAME; sub("^" home, "~", s); return s
        }
        function add(kind, name, val, note, cond,    sec) {
            sec = section()
            if (!(sec in seen)) { seen[sec] = 1; order[++ns] = sec }
            n[sec]++
            k[sec, n[sec]] = kind; nm[sec, n[sec]] = name
            vl[sec, n[sec]] = val; nt[sec, n[sec]] = note
            if (!cond) cnt[name]++
        }
        FNR == 1 { prev = "" }
        /^[ \t]*alias [^=]+=/ {
            line = $0; sub(/^[ \t]*alias[ \t]+/, "", line)
            name = substr(line, 1, index(line, "=") - 1)
            val = substr(line, index(line, "=") + 1)
            note = ""
            q = substr(val, 1, 1)
            if (q == "\047" || q == "\"") {
                e = 0
                for (i = length(val); i > 1; i--) if (substr(val, i, 1) == q) { e = i; break }
                if (e > 1) {
                    rest = substr(val, e + 1)
                    val = substr(val, 2, e - 2)
                    if (match(rest, /#.*/)) note = substr(rest, RSTART + 1)
                }
            }
            sub(/^[ \t]+/, "", note)
            add("alias", name, val, note, $0 ~ /^[ \t]/)
            prev = ""; next
        }
        /^(function[ \t]+)?[A-Za-z][A-Za-z0-9_-]*[ \t]*\(\)/ {
            name = $0; sub(/^function[ \t]+/, "", name); sub(/[ \t]*\(\).*/, "", name)
            add("func", name, "", prev)
            prev = ""; next
        }
        /^#/ { prev = $0; sub(/^#[ \t]*/, "", prev); next }
        { prev = "" }
        END {
            for (i = 1; i <= ns; i++) {
                sec = order[i]
                printf "\n%s%s%s %s(%d)%s\n", b c, sec, r, d, n[sec], r
                for (j = 1; j <= n[sec]; j++) {
                    name = nm[sec, j]
                    flag = (cnt[name] > 1) ? x " DUPLICATE" r : ""
                    if (k[sec, j] == "alias") {
                        printf "  %s%-34s%s %s%s", g, name, r, vl[sec, j], flag
                        if (nt[sec, j] != "") printf "  %s# %s%s", d, nt[sec, j], r
                        printf "\n"
                    } else {
                        printf "  %s%-34s%s %sfunction%s", y, name, r, d, r
                        if (nt[sec, j] != "") printf " %s# %s%s", d, nt[sec, j], r
                        printf "%s\n", flag
                    }
                }
            }
        }' $files
}

