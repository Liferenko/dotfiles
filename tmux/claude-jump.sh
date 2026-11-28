#!/bin/sh
# claude-jump.sh — jumps to the next tmux window where Claude needs attention.
#
# Replaces the jump script of tmux-claude-status, which skips "waiting"
# windows. Priority: need_input > error > waiting. Within one status the
# script cycles over the stable order of `tmux list-windows -a`, so repeated
# presses visit every such window.
#
# Reads @claude_win_status, which tmux-claude-status sets per window.

[ -n "$TMUX" ] || exit 0
cur=$(tmux display -p '#{window_id}')

pick_next() {  # $1 = status to look for; switch + exit when found
  first=""; next=""; seen=0
  for w in $(tmux list-windows -a -F '#{window_id}|#{@claude_win_status}' \
             | awk -F'|' -v st="$1" '$2==st{print $1}'); do
    [ -z "$first" ] && first=$w
    [ "$seen" = 1 ] && { next=$w; break; }
    [ "$w" = "$cur" ] && seen=1
  done
  [ -n "$next" ] || next=$first  # wrap, or current window not in the list
  # The current window is the only match: nothing to jump to, try the next status.
  [ "$next" = "$cur" ] && return 0
  [ -n "$next" ] && { tmux switch-client -t "$next"; exit 0; }
}

pick_next need_input
pick_next error
pick_next waiting
tmux display-message "claude: no other window needs attention"
