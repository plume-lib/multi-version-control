# shellcheck shell=bash
. "$(dirname "$0")/../common.sh"
make_git_remote remote
clone_git remote super
# A clone inside the superproject, which the .mvc-checkouts file lists.
clone_git remote super/lib
# A submodule whose name starts with "lib".
git -C super -c protocol.file.allow=always submodule add -q "$HOME/remote.git" lib-sub
