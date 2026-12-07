#!/usr/bin/env bash
set -eu
: "${SSH_HOST:?missing SSH_HOST}"
: "${SSH_PORT:?missing SSH_PORT}"
: "${SSH_USER:?missing SSH_USER}"
: "${REMOTE_SCRIPT_PATH:?missing REMOTE_SCRIPT_PATH}"
: "${REMOTE_RECORD_PATH:?missing REMOTE_RECORD_PATH}"
ssh -p "$SSH_PORT" \
  -o StrictHostKeyChecking=accept-new \
  -o BatchMode=yes \
  -o ConnectTimeout=20 \
  "$SSH_USER@$SSH_HOST" \
  "date -u; python3 $REMOTE_SCRIPT_PATH; tail -1 $REMOTE_RECORD_PATH | cut -c1-200"
