# shellcheck shell=bash
. "$(dirname "$0")/../common.sh"
make_git_remote remote
clone_git remote proj
git -C proj worktree add -q -b feature ../proj-branch-feature
echo "local change" > proj-branch-feature/file.txt
commit_git proj-branch-feature "A local commit"
# Commit a conflicting change to the remote repository, through a second clone.
clone_git remote other
echo "remote change" > other/file.txt
commit_git other "A conflicting commit"
git -C other push -q origin master
git -C proj fetch -q
git -C proj-branch-feature merge -q origin/master > /dev/null || true
