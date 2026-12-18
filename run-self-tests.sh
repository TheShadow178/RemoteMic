#!/bin/zsh
set -euo pipefail

SCRIPT_DIR="${0:A:h}"
OUTPUT="$SCRIPT_DIR/.build/remotemic-self-test"

mkdir -p "${OUTPUT:h}"
swiftc \
  "$SCRIPT_DIR/Sources/RemoteMic/ATVV/BridgeError.swift" \
  "$SCRIPT_DIR/Sources/RemoteMic/ATVV/ADPCMDecoder.swift" \
  "$SCRIPT_DIR/Sources/RemoteMic/ATVV/ATVVProtocol.swift" \
  "$SCRIPT_DIR/Sources/RemoteMic/Localization.swift" \
  "$SCRIPT_DIR/Sources/RemoteMic/AppStorage.swift" \
  "$SCRIPT_DIR/Sources/RemoteMic/InputTrigger.swift" \
  "$SCRIPT_DIR/Sources/RemoteMic/RemoteOneShot.swift" \
  "$SCRIPT_DIR/Sources/RemoteMic/Log.swift" \
  "$SCRIPT_DIR/Sources/RemoteMic/RemoteMappingSupport.swift" \
  "$SCRIPT_DIR/Sources/RemoteMic/RemoteActionSequence.swift" \
  "$SCRIPT_DIR/SelfTests/main.swift" \
  "$SCRIPT_DIR/SelfTests/ActionTests.swift" \
  -o "$OUTPUT"
"$OUTPUT"
