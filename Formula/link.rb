class Link < Formula
  desc "A local MCP gateway for tools, APIs and TypeScript apps"
  homepage "https://github.com/novnski/link#readme"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/novnski/link/releases/download/v0.3.0/link-aarch64-apple-darwin.tar.gz"
      sha256 "148ded50b0e3d0f2e305aae25b6af6313fcb5345759dc692fa05ba4d00bbf2b7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/novnski/link/releases/download/v0.3.0/link-x86_64-apple-darwin.tar.gz"
      sha256 "6db55b62841e7b142fd9e2dd4142f6e65e33f8a32adf175c4e9c4ef3e1ce28d5"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/novnski/link/releases/download/v0.3.0/link-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8a35957f7e606b6b02599d5e6c94595c301663056f98e8a60d988ac1f324656c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/novnski/link/releases/download/v0.3.0/link-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f9631a480dd9f54380211567ee171f2910af9bebb457dbc123f9f2c511fc2b1d"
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
