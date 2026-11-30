# shellcheck shell=bash
. "$(dirname "$0")/../common.sh"
make_git_remote remote
git init -q --bare proj.git
git -C proj.git remote add origin "$HOME/remote.git"
git -C proj.git fetch -q origin
git -C proj.git worktree add -q -b a ../wt-a origin/master
git -C proj.git worktree add -q -b c ../wt-c origin/master
echo "change a" > wt-a/file.txt
commit_git wt-a "A commit on branch a"
echo "change c" > wt-c/file.txt
commit_git wt-c "A commit on branch c"
# Branch "b" is checked out in no working tree.
git -C wt-a switch -q -c b
echo "change b" > wt-a/file.txt
commit_git wt-a "A commit on branch b"
git -C wt-a switch -q a
