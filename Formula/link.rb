class Link < Formula
  desc "A local MCP gateway for tools, APIs and TypeScript apps"
  homepage "https://github.com/novnski/link#readme"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/novnski/link/releases/download/v0.4.0/link-aarch64-apple-darwin.tar.gz"
      sha256 "b4257104a808fd0bad7047ce27cad58b96c00fc52fb2059bf9462b0349ff180a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/novnski/link/releases/download/v0.4.0/link-x86_64-apple-darwin.tar.gz"
      sha256 "256963245384363732d96461beb76c0991b5ed3d263c235a17e79766eb4acdb0"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/novnski/link/releases/download/v0.4.0/link-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5e6798841ed9b0b31823c05a827ac9432d1ba124116c221fe8fa35db79e5de1d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/novnski/link/releases/download/v0.4.0/link-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "91dd51a8c9eea2be652e1723be41a0ebd4f7954e61f6b9c5ba5582d9fbab095f"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin": {},
    "x86_64-pc-windows-gnu": {},
    "x86_64-unknown-linux-gnu": {}
  }

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "mlink"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "mlink"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "mlink"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "mlink"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
