#!/bin/bash
set -eu
cd "$(dirname "$0")"
mkdir -p build
if [[ -n ${DERPL_SDK:-} ]]; then ln -sfnT "$(realpath -e "$DERPL_SDK")" sdk; fi
if [[ -n ${DERP_UI:-} ]]; then ln -sfnT "$(realpath -e "$DERP_UI")" ui; fi
ln -sfn /usr/lib/derpecosystem/worker/lib/libharfbuzz.so.0 build/libharfbuzz.so.0
sdk/bin/derp build derp.toml "$@" -o build/derp-agent
