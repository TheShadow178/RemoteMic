#!/bin/zsh
set -euo pipefail

LABEL="com.theshadow178.RemoteMic.hidhelper"
HELPER_DEST="/Library/PrivilegedHelperTools/$LABEL"
PLIST_DEST="/Library/LaunchDaemons/$LABEL.plist"

if [[ $EUID -ne 0 ]]; then
  exec sudo "$0" "$@"
fi

launchctl bootout system "$PLIST_DEST" 2>/dev/null || true
rm -f "$PLIST_DEST" "$HELPER_DEST"

# Also remove helper jobs left behind by earlier installs with other labels.
for stale_plist in /Library/LaunchDaemons/*.hidhelper.plist(N); do
  stale_label=$(/usr/libexec/PlistBuddy -c "Print :Label" "$stale_plist" 2>/dev/null) || continue
  launchctl bootout system "$stale_plist" 2>/dev/null || true
  rm -f "$stale_plist" "/Library/PrivilegedHelperTools/$stale_label"
done

print "Removed: $HELPER_DEST"
print "Removed: $PLIST_DEST"
