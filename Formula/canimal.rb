class Canimal < Formula
  desc "Command-line tool and MCP server for the Canimal CAN-USB"
  homepage "https://docs.canimal.io/products/can_to_usb/canimal_tool/"
  version "1.3.0"

  # canimal update runs both.
  depends_on "dfu-util"
  uses_from_macos "curl"

  # update.sh rewrites the version and the four checksums.
  on_macos do
    on_arm do
      url "https://docs.canimal.io/firmware/can-usb/#{version}/canimal-macos-arm64"
      sha256 "0d13e6c764d6ae9e5c9b6ec226c5371a402beb1d83d308c9ee95ab0eaf97cf45"
    end
    on_intel do
      url "https://docs.canimal.io/firmware/can-usb/#{version}/canimal-macos-x86_64"
      sha256 "b4e2b3722c7654ab815656c4384b283cbec6615846800a27205ba2847e906df5"
    end
  end
  on_linux do
    on_arm do
      url "https://docs.canimal.io/firmware/can-usb/#{version}/canimal-linux-arm64"
      sha256 "2150510ecfc97d2e740dd75050c9a76b0cb3c20f4208e6bd595b4a5125c582cc"
    end
    on_intel do
      url "https://docs.canimal.io/firmware/can-usb/#{version}/canimal-linux-x86_64"
      sha256 "225d473c29104eb5727531f0ffc4398490b8d9057605ef6e9bdcc9f5fdc305a9"
    end
  end

  def install
    bin.install Dir["canimal-*"].first => "canimal"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/canimal --version")
  end
end
