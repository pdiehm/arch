#!/usr/bin/env bash

SCRIPT="s/^\w+ \w+ \S+ \S+ ([^:[]+)[^:]*: (.+)/\1:::\2/;"
SCRIPT+="s/^systemd:::Startup finished in .+ = (.+)\.$/[systemd] Booted in \1/p;"
SCRIPT+="s/^systemd:::(\S+): Failed with result '(.+)'\.$/[systemd] \1 failed: \2/p;"
SCRIPT+="/^sudo:::\s*root : .*$/! s/^sudo:::\s+(\S+) : .* USER=(\S+) .* COMMAND=(.+)$/[sudo] \1 as \2: \3/p;"
SCRIPT+="s/^sshd-session:::(Accepted|Failed) publickey for (\S+) from (\S+) port \w+ ssh2: .*$/[ssh] \1 publickey for \2 from \3/p;"

journalctl --follow --no-tail | sed -Enu "$SCRIPT" | xargs -d "\n" -n 1 ntfy
