# shellcheck shell=bash
. "$(dirname "$0")/../common.sh"
make_git_remote remote
clone_git remote proj
# Branch "a" is checked out in a linked worktree that the program does not process.
git -C proj worktree add -q -b a ../other-worktree
echo "change a" > other-worktree/file.txt
commit_git other-worktree "A commit on branch a"
