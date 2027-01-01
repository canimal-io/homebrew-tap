class Canimal < Formula
  desc "Command-line tool and MCP server for the Canimal CAN-USB"
  homepage "https://docs.canimal.io/products/can_to_usb/canimal_tool/"
  version "1.4.1"

  # canimal update runs both.
  depends_on "dfu-util"
  uses_from_macos "curl"

  # update.sh rewrites the version and the four checksums.
  on_macos do
    on_arm do
      url "https://docs.canimal.io/firmware/can-usb/#{version}/canimal-macos-arm64"
      sha256 "1e05454405875d70df0b4713759863226367e260e515fc0b69601d78cd4b1cf7"
    end
    on_intel do
      url "https://docs.canimal.io/firmware/can-usb/#{version}/canimal-macos-x86_64"
      sha256 "3835bf18fdb6b13e346e4d63fa94e2835245ca17ce5a061b8f36a8e0a58b77c5"
    end
  end
  on_linux do
    on_arm do
      url "https://docs.canimal.io/firmware/can-usb/#{version}/canimal-linux-arm64"
      sha256 "482de0ef0ff331c7a16d47247921185d64eec9e4d88cea92de5d179ddc4088bb"
    end
    on_intel do
      url "https://docs.canimal.io/firmware/can-usb/#{version}/canimal-linux-x86_64"
      sha256 "dd9302c64d8f5fb50ab50b76c8154ee98c37778641d260000e89edbd8eb0ea77"
    end
  end

  def install
    bin.install Dir["canimal-*"].first => "canimal"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/canimal --version")
  end
end
