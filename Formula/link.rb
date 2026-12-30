class Link < Formula
  desc "A local MCP gateway for tools, APIs and TypeScript apps"
  homepage "https://github.com/novnski/link#readme"
  version "0.4.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/novnski/link/releases/download/v0.4.1/link-aarch64-apple-darwin.tar.gz"
      sha256 "7b416ca2e67740633185624335cf8e07852f5479192b887937f94477104615e7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/novnski/link/releases/download/v0.4.1/link-x86_64-apple-darwin.tar.gz"
      sha256 "fc0e47b9f328b2365e5373554103356f293f6ab5da0da1ceba5d0ed13ea86a75"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/novnski/link/releases/download/v0.4.1/link-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b69a1722e2fcfb5fa8b9f8e77c5150f029c557ed92b774f3ceb48bcffd39bb0e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/novnski/link/releases/download/v0.4.1/link-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4134d5f46879a160e7a5151b420798055ec1724cc773e020b219e62e91a647a0"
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
