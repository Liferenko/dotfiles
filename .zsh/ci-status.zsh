# CI status of the HEAD commit in the prompt (GitHub check-runs via gh)
_ci_cache_dir="${XDG_CACHE_HOME:-$HOME/.cache}/zsh-ci-status"
mkdir -p "$_ci_cache_dir"

_ci_status_fetch() {  # $1 = sha, $2 = cache file
  local out
  out=$(gh api "repos/{owner}/{repo}/commits/$1/check-runs" --jq '
    [.check_runs[] |
      if .status != "completed" then "pending"
      elif (.conclusion == "success" or .conclusion == "skipped" or .conclusion == "neutral") then "ok"
      else "fail" end]
    | if length == 0 then "none"
      elif any(. == "fail") then "fail"
      elif any(. == "pending") then "pending"
      else "ok" end' 2>/dev/null) || return
  print -r -- "$out" >| "$2"
}

_ci_status_precmd() {
  CI_STATUS=""
  local sha; sha=$(git rev-parse HEAD 2>/dev/null) || return
  local f="$_ci_cache_dir/$sha" state=""
  [[ -r $f ]] && state=$(<$f)
  case $state in
    ok)      CI_STATUS="%F{green}✔%f " ;;
    fail)    CI_STATUS="%F{red}✘%f " ;;
    pending) CI_STATUS="%F{yellow}●%f " ;;
  esac
  [[ $state == ok ]] && return           # final state, no refresh
  local stale=($f(Nms+30))               # refresh at most every 30 s
  if [[ ! -e $f ]] || (( $#stale )); then
    touch $f
    ( _ci_status_fetch $sha $f & )
  fi
}
autoload -Uz add-zsh-hook
add-zsh-hook precmd _ci_status_precmd
PROMPT+='${CI_STATUS}'
