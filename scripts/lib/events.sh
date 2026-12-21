#!/usr/bin/env bash

# The contract event topics accepted by scripts/events.sh.
JAR_EVENTS=(
  jar_crtd splits jar_xfer jar_rnm min_tip tip
  lock rm_req rm_cancel recov_req recov_can jar_pause jar_recov jar_del
  withdraw wd_to recr_add recr_del recr_upd max_tip fee_held
)
ADMIN_EVENTS=(
  tk_allow tk_dis tip_hook reg_set fee_set fee_rcpt
  pause resume adm_xfer upgrade migrate
)
VALID_EVENTS=("${JAR_EVENTS[@]}" "${ADMIN_EVENTS[@]}")

is_jar_event() {
  local event
  for event in "${JAR_EVENTS[@]}"; do
    [ "${event}" = "$1" ] && return 0
  done
  return 1
}
