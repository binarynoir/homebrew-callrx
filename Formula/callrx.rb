# typed: false
# frozen_string_literal: true

# Homebrew formula for callrx — beautiful amateur radio callsign lookup.
#
# This formula installs the prebuilt release binary for your platform, so it
# does not require a Rust toolchain. It is regenerated automatically on every
# release by the `update-homebrew.yml` workflow in binarynoir/callrx.
class Callrx < Formula
  desc "Beautiful amateur radio callsign lookup for the terminal"
  homepage "https://github.com/binarynoir/callrx"
  version "0.10.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/binarynoir/callrx/releases/download/v0.10.1/callrx-v0.10.1-aarch64-apple-darwin.tar.gz"
      sha256 "1027147f54b4bf74d8b5f784903cfb2e766ae55ceccd7bcc781ae77836cc8001"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/binarynoir/callrx/releases/download/v0.10.1/callrx-v0.10.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2fe5007ead9bc26ef88f3aca1641659833bf37f713ef0e065320d55a0deb79ef"
    end
    on_intel do
      url "https://github.com/binarynoir/callrx/releases/download/v0.10.1/callrx-v0.10.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "48479a6fef3c69204e1c348cda2c801afca77d8c966f7af26d39541374fe850b"
    end
  end

  def install
    bin.install "callrx"
    man1.install "man/callrx.1"
    generate_completions_from_executable(bin/"callrx", "completions")
  end

  def caveats
    <<~EOS
      If callrx is not immediately available in your current shell, run:
        source ~/.zshrc
      or open a new terminal window.
    EOS
  end

  test do
    assert_match "callrx #{version}", shell_output("#{bin}/callrx --version")
  end
end
