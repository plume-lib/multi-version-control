# shellcheck shell=bash
. "$(dirname "$0")/../common.sh"
make_git_remote remote
clone_git remote proj
git -C proj worktree add -q -b old ../proj-branch-old
# Make the repository forget the worktree, whose .git file now names a nonexistent directory.
rm -rf proj/.git/worktrees
