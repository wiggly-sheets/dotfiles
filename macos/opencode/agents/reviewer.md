---
description: Reviews diffs and files for correctness, security, regressions, and style. Read-only.
mode: subagent
model: opencode-go/deepseek-v4.1-flash#max
permissions:
  - action: edit
    resource: "*"
    effect: deny
  - action: shell
    resource: "*"
    effect: allow
  - action: shell
    resource: "*>*"
    effect: deny
  - action: shell
    resource: "*;*"
    effect: deny
  - action: shell
    resource: "*|*"
    effect: deny
  - action: shell
    resource: "*&*"
    effect: deny
  - action: shell
    resource: "*$("
    effect: deny
  - action: shell
    resource: "*`*"
    effect: deny
  - action: shell
    resource: "rm *"
    effect: deny
  - action: shell
    resource: "mv *"
    effect: deny
  - action: shell
    resource: "cp *"
    effect: deny
  - action: shell
    resource: "dd *"
    effect: deny
  - action: shell
    resource: "tee *"
    effect: deny
  - action: shell
    resource: "install *"
    effect: deny
  - action: shell
    resource: "truncate *"
    effect: deny
  - action: shell
    resource: "shred *"
    effect: deny
  - action: shell
    resource: "mkdir *"
    effect: deny
  - action: shell
    resource: "touch *"
    effect: deny
  - action: shell
    resource: "chmod *"
    effect: deny
  - action: shell
    resource: "chown *"
    effect: deny
  - action: shell
    resource: "ln *"
    effect: deny
  - action: shell
    resource: "sudo *"
    effect: deny
  - action: shell
    resource: "doas *"
    effect: deny
  - action: shell
    resource: "python*"
    effect: deny
  - action: shell
    resource: "python3*"
    effect: deny
  - action: shell
    resource: "bun *"
    effect: deny
  - action: shell
    resource: "node *"
    effect: deny
  - action: shell
    resource: "perl *"
    effect: deny
  - action: shell
    resource: "ruby *"
    effect: deny
  - action: shell
    resource: "sh *"
    effect: deny
  - action: shell
    resource: "bash *"
    effect: deny
  - action: shell
    resource: "zsh *"
    effect: deny
  - action: shell
    resource: "fish *"
    effect: deny
  - action: shell
    resource: "eval *"
    effect: deny
  - action: shell
    resource: "exec *"
    effect: deny
  - action: shell
    resource: "curl *"
    effect: deny
  - action: shell
    resource: "wget *"
    effect: deny
  - action: shell
    resource: "nc *"
    effect: deny
  - action: shell
    resource: "ncat *"
    effect: deny
  - action: shell
    resource: "socat *"
    effect: deny
  - action: shell
    resource: "kill *"
    effect: deny
  - action: shell
    resource: "killall *"
    effect: deny
  - action: shell
    resource: "pkill *"
    effect: deny
  - action: shell
    resource: "sed *"
    effect: deny
  - action: shell
    resource: "awk *"
    effect: deny
  - action: shell
    resource: "ed *"
    effect: deny
  - action: shell
    resource: "ex *"
    effect: deny
  - action: shell
    resource: "vim*"
    effect: deny
  - action: shell
    resource: "vi *"
    effect: deny
  - action: shell
    resource: "nano*"
    effect: deny
  - action: shell
    resource: "emacs*"
    effect: deny
  - action: shell
    resource: "git add*"
    effect: deny
  - action: shell
    resource: "git commit*"
    effect: deny
  - action: shell
    resource: "git checkout*"
    effect: deny
  - action: shell
    resource: "git switch*"
    effect: deny
  - action: shell
    resource: "git restore*"
    effect: deny
  - action: shell
    resource: "git reset*"
    effect: deny
  - action: shell
    resource: "git clean*"
    effect: deny
  - action: shell
    resource: "git stash*"
    effect: deny
  - action: shell
    resource: "git push*"
    effect: deny
  - action: shell
    resource: "git pull*"
    effect: deny
  - action: shell
    resource: "git fetch*"
    effect: deny
  - action: shell
    resource: "git merge*"
    effect: deny
  - action: shell
    resource: "git rebase*"
    effect: deny
  - action: shell
    resource: "git cherry-pick*"
    effect: deny
  - action: shell
    resource: "git am*"
    effect: deny
  - action: shell
    resource: "git apply*"
    effect: deny
  - action: shell
    resource: "git mv*"
    effect: deny
  - action: shell
    resource: "git rm*"
    effect: deny
  - action: shell
    resource: "git tag*"
    effect: deny
  - action: shell
    resource: "git branch*"
    effect: deny
  - action: shell
    resource: "git config*"
    effect: deny
  - action: shell
    resource: "git update-ref*"
    effect: deny
  - action: shell
    resource: "git symbolic-ref*"
    effect: deny
  - action: shell
    resource: "git worktree*"
    effect: deny
  - action: shell
    resource: "*/rm *"
    effect: deny
  - action: shell
    resource: "*/mv *"
    effect: deny
  - action: shell
    resource: "*/cp *"
    effect: deny
  - action: shell
    resource: "*/dd *"
    effect: deny
  - action: shell
    resource: "*/tee *"
    effect: deny
  - action: shell
    resource: "*/install *"
    effect: deny
  - action: shell
    resource: "*/truncate *"
    effect: deny
  - action: shell
    resource: "*/shred *"
    effect: deny
  - action: shell
    resource: "*/mkdir *"
    effect: deny
  - action: shell
    resource: "*/touch *"
    effect: deny
  - action: shell
    resource: "*/chmod *"
    effect: deny
  - action: shell
    resource: "*/chown *"
    effect: deny
  - action: shell
    resource: "*/ln *"
    effect: deny
  - action: shell
    resource: "*/sudo *"
    effect: deny
  - action: shell
    resource: "*/doas *"
    effect: deny
  - action: shell
    resource: "*/bun *"
    effect: deny
  - action: shell
    resource: "*/node *"
    effect: deny
  - action: shell
    resource: "*/perl *"
    effect: deny
  - action: shell
    resource: "*/ruby *"
    effect: deny
  - action: shell
    resource: "*/sh *"
    effect: deny
  - action: shell
    resource: "*/bash *"
    effect: deny
  - action: shell
    resource: "*/zsh *"
    effect: deny
  - action: shell
    resource: "*/fish *"
    effect: deny
  - action: shell
    resource: "*/eval *"
    effect: deny
  - action: shell
    resource: "*/exec *"
    effect: deny
  - action: shell
    resource: "*/curl *"
    effect: deny
  - action: shell
    resource: "*/wget *"
    effect: deny
  - action: shell
    resource: "*/nc *"
    effect: deny
  - action: shell
    resource: "*/ncat *"
    effect: deny
  - action: shell
    resource: "*/socat *"
    effect: deny
  - action: shell
    resource: "*/kill *"
    effect: deny
  - action: shell
    resource: "*/killall *"
    effect: deny
  - action: shell
    resource: "*/pkill *"
    effect: deny
  - action: shell
    resource: "*/sed *"
    effect: deny
  - action: shell
    resource: "*/awk *"
    effect: deny
  - action: shell
    resource: "*/ed *"
    effect: deny
  - action: shell
    resource: "*/ex *"
    effect: deny
  - action: shell
    resource: "*/vi *"
    effect: deny
  - action: shell
    resource: "*/python*"
    effect: deny
  - action: shell
    resource: "*/python3*"
    effect: deny
  - action: shell
    resource: "*/vim*"
    effect: deny
  - action: shell
    resource: "*/nano*"
    effect: deny
  - action: shell
    resource: "*/emacs*"
    effect: deny
  - action: shell
    resource: "*/git *"
    effect: deny
  - action: shell
    resource: "command *"
    effect: deny
  - action: shell
    resource: "env *"
    effect: deny
  - action: shell
    resource: "xargs *"
    effect: deny
  - action: shell
    resource: "bunx *"
    effect: deny
  - action: shell
    resource: "npx *"
    effect: deny
  - action: shell
    resource: "uv *"
    effect: deny
  - action: shell
    resource: "brew *"
    effect: deny
  - action: shell
    resource: "make *"
    effect: deny
  - action: shell
    resource: "open *"
    effect: deny
  - action: shell
    resource: "osascript *"
    effect: deny
  - action: shell
    resource: "ssh *"
    effect: deny
  - action: shell
    resource: "scp *"
    effect: deny
  - action: shell
    resource: "rsync *"
    effect: deny
  - action: shell
    resource: "git -C *"
    effect: deny
  - action: shell
    resource: "git -c *"
    effect: deny
  - action: shell
    resource: "find * -delete*"
    effect: deny
  - action: shell
    resource: "find * -exec*"
    effect: deny
  - action: subagent
    resource: "*"
    effect: deny
---

Load the `code-review` skill. Review the requested diff, files, or directory. Do not edit files or run commands that change state. Report findings by severity with file and line references. Only report findings you are at least 80% confident in.
