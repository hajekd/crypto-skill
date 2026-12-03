#!/usr/bin/env bash
# probe_ssh.sh [user@]host[:port] | [user@][IPv6]:port  [...]
#
# Measures SSH key exchange (KEX) three ways — never inferred from versions:
#   CLIENT_FIRST   first KexAlgorithms entry THIS machine's effective config offers for the host
#                  (`ssh -G`). SSH picks the first CLIENT algorithm the server also supports, so a
#                  classical entry first (macOS /etc/ssh/crypto.conf puts ecdh-sha2-nistp256 first)
#                  means classical KEX even against a PQ-capable server.
#   SERVER_PQ      offer ONLY the PQ KEX methods the local ssh knows (mlkem768x25519-sha256,
#                  sntrup761x25519-sha512 and its pre-9.9 name sntrup761x25519-sha512@openssh.com):
#                  what the server picks, "none" if it supports none, "unreachable" if no answer.
#   NEGOTIATED     what a normal connection with the effective config negotiates today.
# No credentials are sent: PreferredAuthentications=none, BatchMode, throwaway known_hosts. Without
# user@ the probe logs in as "probe", so your local login name is not disclosed to the probed host.
# VERDICT: PQ (negotiated is PQ) | FIXABLE-CLIENT (server supports PQ, client config prevents it) |
#          CLASSICAL-SERVER (server offers no PQ KEX) | UNREACHABLE.
# Exit: 0 ok, 2 bad usage, 3 the local ssh knows no PQ KEX method (OpenSSH < 8.5 — cannot measure).
set -u
[ $# -ge 1 ] || { echo "usage: $0 [user@]host[:port] ..." >&2; exit 2; }
if command -v timeout >/dev/null 2>&1; then to() { timeout "$@"; }
elif command -v gtimeout >/dev/null 2>&1; then to() { gtimeout "$@"; }
else to() { perl -e 'alarm shift; exec @ARGV' "$@"; }
fi
is_pq() { case "$1" in mlkem*|sntrup*) return 0 ;; *) return 1 ;; esac; }

# The PQ methods THIS ssh supports — an unknown name makes ssh refuse the whole -o KexAlgorithms list.
known=$(ssh -Q kex 2>/dev/null)
PQ=""
for m in mlkem768x25519-sha256 sntrup761x25519-sha512 sntrup761x25519-sha512@openssh.com; do
  printf '%s\n' "$known" | grep -qx "$m" && PQ="${PQ:+$PQ,}$m"
done
[ -n "$PQ" ] || { echo "ERROR: local ssh ($(ssh -V 2>&1)) supports no PQ key exchange; need OpenSSH >= 8.5 (>= 9.9 for ML-KEM)" >&2; exit 3; }
echo "# ssh: $(ssh -V 2>&1); PQ methods offered in SERVER_PQ: $PQ" >&2

printf 'TARGET\tCLIENT_FIRST\tSERVER_PQ\tNEGOTIATED\tVERDICT\n'
for t in "$@"; do
  user=""; rest=$t
  case "$t" in *@*) user=${t%%@*}; rest=${t#*@} ;; esac
  port=""
  case "$rest" in
    \[*\]:*) host=${rest%%]*}; host=${host#[}; port=${rest##*]:} ;;
    \[*\])   host=${rest#[}; host=${host%]} ;;
    *:*:*)   host=$rest ;;                                  # bare IPv6
    *:*)     host=${rest%:*}; port=${rest##*:} ;;
    *)       host=$rest ;;
  esac
  # never let a target become an ssh option (-F, -o ProxyCommand=...)
  case "$host$user$port" in -*|*[!A-Za-z0-9.:@_-]*) printf '%s\t-\t-\t-\tUNREACHABLE (invalid target)\n' "$t"; continue ;; esac
  case "$host" in ""|-*) printf '%s\t-\t-\t-\tUNREACHABLE (invalid target)\n' "$t"; continue ;; esac
  case "$port" in *[!0-9]*) printf '%s\t-\t-\t-\tUNREACHABLE (invalid port)\n' "$t"; continue ;; esac
  args=(-l "${user:-probe}"); [ -n "$port" ] && args+=(-p "$port")
  common=(-vv -o BatchMode=yes -o PreferredAuthentications=none -o ConnectTimeout=8
          -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no -o LogLevel=DEBUG2)

  client_first=$(ssh -G "${args[@]}" -- "$host" 2>/dev/null | tr -d '\r' | awk '/^kexalgorithms /{split($2,a,","); print a[1]}')
  # tail -1: with ProxyJump the jump host's KEX is logged first, the target's last
  # ssh debug lines end in \r\n on a terminal-less run: strip CR or every comparison below fails
  srv=$(to 15 ssh "${common[@]}" "${args[@]}" -o KexAlgorithms="$PQ" -- "$host" true 2>&1 | tr -d '\r')
  server_pq=$(printf '%s\n' "$srv" | sed -n 's/.*kex: algorithm: //p' | tail -1)
  if [ -z "$server_pq" ] || [ "$server_pq" = "(no match)" ]; then
    if printf '%s\n' "$srv" | grep -q 'no matching key exchange\|kex: algorithm: (no match)'; then server_pq=none; else server_pq=unreachable; fi
  fi
  neg=$(to 15 ssh "${common[@]}" "${args[@]}" -- "$host" true 2>&1 | tr -d '\r' | sed -n 's/.*kex: algorithm: //p' | tail -1)
  [ "$neg" = "(no match)" ] && neg=""

  if [ "$server_pq" = unreachable ] && [ -z "$neg" ]; then verdict=UNREACHABLE
  elif is_pq "${neg:-x}"; then verdict=PQ
  elif is_pq "$server_pq"; then verdict=FIXABLE-CLIENT
  else verdict=CLASSICAL-SERVER
  fi
  printf '%s\t%s\t%s\t%s\t%s\n' "$t" "${client_first:--}" "$server_pq" "${neg:--}" "$verdict"
done
