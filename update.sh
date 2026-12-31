#!/bin/sh
# Point Formula/canimal.rb at the newest stable release in the list on docs.canimal.io.
# Another list: ./update.sh file:///path/to/can-usb.json
set -eu
cd "$(dirname "$0")"

# The version and four checksums, one per line. Anything else in their place stops the script.
values=$(curl -fsSL "${1:-https://docs.canimal.io/firmware/can-usb.json}" | jq -r '
  def only($re): if type == "string" and test("\\A" + $re + "\\z") then . else error("unexpected value in the list") end;
  [.releases[] | select(.channel == "stable" and .canimal)]
  | max_by(.version | split(".") | map(tonumber))
  | (.version | only("[0-9]+\\.[0-9]+\\.[0-9]+")),
    (.canimal
      | (.others | map({(.platform): .sha256}) | add) + {"linux-x86_64": .sha256}
      | .["macos-arm64"], .["macos-x86_64"], .["linux-arm64"], .["linux-x86_64"]
      | only("[0-9a-f]{64}"))')
# shellcheck disable=SC2086 # one argument per line
set -- $values
[ $# -eq 5 ]

trap 'rm -f canimal.rb.new' EXIT
# Each checksum is on the line after its url.
sed -E "s/^  version \"[^\"]*\"/  version \"$1\"/
  /canimal-macos-arm64\"/{n;s/\"[0-9a-f]{64}\"/\"$2\"/;}
  /canimal-macos-x86_64\"/{n;s/\"[0-9a-f]{64}\"/\"$3\"/;}
  /canimal-linux-arm64\"/{n;s/\"[0-9a-f]{64}\"/\"$4\"/;}
  /canimal-linux-x86_64\"/{n;s/\"[0-9a-f]{64}\"/\"$5\"/;}" Formula/canimal.rb > canimal.rb.new
for value; do grep -qF "\"$value\"" canimal.rb.new; done
cat canimal.rb.new > Formula/canimal.rb
printf 'canimal %s\n' "$1"
