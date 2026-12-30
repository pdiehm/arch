#!/bin/sh

rm -rf /config/synapse
envsubst < /init/synapse.yaml > /config/synapse/homeserver.yaml
envsubst < /init/synapse-livekit.yaml > /config/synapse/livekit.yaml
printenv SYNAPSE_SIGNING_KEY > /config/synapse/signing.key
chown -R 991:991 /config/synapse /data/synapse

rm -rf /config/maubot
envsubst < /init/maubot.yaml > /config/maubot/config.yaml
mkdir -p /data/maubot/plugins /data/maubot/data
chown -R 1337:1337 /config/maubot /data/maubot
