# shellcheck shell=bash
. "$(dirname "$0")/../common.sh"
make_git_remote remote
mkdir gitdirs
git clone -q --separate-git-dir="$HOME/gitdirs/proj" "$HOME/remote.git" proj
