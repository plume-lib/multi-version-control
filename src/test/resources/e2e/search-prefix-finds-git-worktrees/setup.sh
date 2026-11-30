# shellcheck shell=bash
. "$(dirname "$0")/../common.sh"
make_git_remote remote
clone_git remote proj
git -C proj worktree add -q -b feature ../proj-branch-feature
