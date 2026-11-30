# shellcheck shell=bash
. "$(dirname "$0")/../common.sh"
make_git_remote remote
clone_git remote proj
# Branch "rebased" is checked out in a linked worktree, where a rebase has stopped on a conflict.
git -C proj worktree add -q -b rebased ../proj-branch-rebased
echo "local change" > proj-branch-rebased/file.txt
commit_git proj-branch-rebased "A local commit"
clone_git remote other
echo "remote change" > other/file.txt
commit_git other "A conflicting commit"
git -C other push -q origin master
git -C proj fetch -q
git -C proj-branch-rebased rebase origin/master > /dev/null 2>&1 || true
# Branch "bisected" is checked out in a linked worktree, where a bisect is in progress.
git -C proj worktree add -q -b bisected ../proj-branch-bisected
echo "change 1" > proj-branch-bisected/file1.txt
commit_git proj-branch-bisected "First commit on branch bisected"
echo "change 2" > proj-branch-bisected/file2.txt
commit_git proj-branch-bisected "Second commit on branch bisected"
git -C proj-branch-bisected bisect start HEAD master > /dev/null
