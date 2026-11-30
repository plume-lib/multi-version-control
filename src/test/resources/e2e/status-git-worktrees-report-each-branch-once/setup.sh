# shellcheck shell=bash
. "$(dirname "$0")/../common.sh"
make_git_remote remote
clone_git remote proj
# Branch "a" is checked out in a linked worktree.
git -C proj worktree add -q -b a ../proj-branch-a
echo "change a" > proj-branch-a/file.txt
commit_git proj-branch-a "A commit on branch a"
# Branch "b" is checked out in no working tree.
git -C proj branch b
git -C proj switch -q b
echo "change b" > proj/file.txt
commit_git proj "A commit on branch b"
git -C proj switch -q master
