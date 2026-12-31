class Canimal < Formula
  desc "Command-line tool and MCP server for the Canimal CAN-USB"
  homepage "https://docs.canimal.io/products/can_to_usb/canimal_tool/"
  version "1.4.0"

  # canimal update runs both.
  depends_on "dfu-util"
  uses_from_macos "curl"

  # update.sh rewrites the version and the four checksums.
  on_macos do
    on_arm do
      url "https://docs.canimal.io/firmware/can-usb/#{version}/canimal-macos-arm64"
      sha256 "fd29554aa4d7ea0a55ac70275b8a90ba8544b141926d0cbd8bfc3347dc4a223d"
    end
    on_intel do
      url "https://docs.canimal.io/firmware/can-usb/#{version}/canimal-macos-x86_64"
      sha256 "929c6fae168ad466576ddc4ed98a4be2046441ecddd6bb7dac477a48f2d185a1"
    end
  end
  on_linux do
    on_arm do
      url "https://docs.canimal.io/firmware/can-usb/#{version}/canimal-linux-arm64"
      sha256 "2e29d7c1421c0b8e370aeb0a9db36db4fe78ce6f255e52530d8be626b8125bdd"
    end
    on_intel do
      url "https://docs.canimal.io/firmware/can-usb/#{version}/canimal-linux-x86_64"
      sha256 "d3e2795ae2a14a3e27547e2b18882b94750e53d43ab31aa54088e437ae658b98"
    end
  end

  def install
    bin.install Dir["canimal-*"].first => "canimal"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/canimal --version")
  end
end
