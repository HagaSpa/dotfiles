# cargo
[ -f "$HOME/.cargo/env" ] && source "$HOME/.cargo/env"

prb() {
  cd ~/workspaces/OLTAInc && claude "/pr-brief $1"
}
