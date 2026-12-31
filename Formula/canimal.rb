class Canimal < Formula
  desc "Command-line tool and MCP server for the Canimal CAN-USB"
  homepage "https://docs.canimal.io/products/can_to_usb/canimal_tool/"
  version "1.3.1"

  # canimal update runs both.
  depends_on "dfu-util"
  uses_from_macos "curl"

  # update.sh rewrites the version and the four checksums.
  on_macos do
    on_arm do
      url "https://docs.canimal.io/firmware/can-usb/#{version}/canimal-macos-arm64"
      sha256 "ad6ea9e9a78cef5a6c636ea2ce56744010432c72c3613f1cebf4a3821207fbff"
    end
    on_intel do
      url "https://docs.canimal.io/firmware/can-usb/#{version}/canimal-macos-x86_64"
      sha256 "639cbe45e7da949fe524a72535d4f2f6076d6ded9e08cbd1f890a5b01dce8d66"
    end
  end
  on_linux do
    on_arm do
      url "https://docs.canimal.io/firmware/can-usb/#{version}/canimal-linux-arm64"
      sha256 "30624c746fca3c42b81d71a1cf6a01a05146f31075a1c6442e0b8df8c55078bd"
    end
    on_intel do
      url "https://docs.canimal.io/firmware/can-usb/#{version}/canimal-linux-x86_64"
      sha256 "fe3b9764fdc6c8fec1cd657b8ff53d48e172d0cf9c547cef4093bb75b1c37708"
    end
  end

  def install
    bin.install Dir["canimal-*"].first => "canimal"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/canimal --version")
  end
end
