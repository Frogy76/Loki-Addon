#!/usr/bin/with-contenv bashio

if [ ! -d "/data/loki/" ]; then
    bashio::log.info "Ensuring Loki Data directory..."
    mkdir /data/loki/
fi

# Die UID des Benutzers loki haengt vom Basis-Image ab (adduser ohne feste ID).
# Nach einem Restore auf anderer Architektur gehoeren die Daten sonst einer fremden UID.
bashio::log.info "Setting ownership of Loki data directory..."
chown -R loki:loki /data/loki
