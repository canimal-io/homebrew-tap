# Homebrew tap for canimal

`canimal` is the command-line tool and MCP server for the [Canimal CAN-USB](https://docs.canimal.io/products/can_to_usb/canimal_tool/). It runs on macOS and Linux.

Install:

```sh
brew install canimal-io/tap/canimal
```

Update to a new version:

```sh
brew update
brew upgrade canimal
```

This also installs `dfu-util`, and on Linux `curl`, which `canimal update` uses to update the CAN-USB's firmware.

The formula installs the files published on [docs.canimal.io](https://docs.canimal.io/products/can_to_usb/firmware/). A workflow checks for a new release once a day; to run it now, use Actions, "Update canimal", "Run workflow".

Questions: hello@canimal.io
