# shellcheck shell=bash
. "$(dirname "$0")/../common.sh"
make_git_remote remote
clone_git remote proj
git -C proj worktree add -q -b feature ../proj-branch-feature
# A worktree whose .git file names its git directory by a relative path.
git -C proj worktree add -q --relative-paths -b other ../proj-branch-other
# A submodule, whose .git is also a file.
git -C proj -c protocol.file.allow=always submodule add -q "$HOME/remote.git" sub
