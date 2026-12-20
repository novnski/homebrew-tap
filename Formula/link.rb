class Link < Formula
  desc "Ultra-fast, sub-10MB Rust port of Executor — everything your agent needs, drivable as code"
  homepage "https://github.com/novnski/link#readme"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/novnski/link/releases/download/v0.2.0/link-aarch64-apple-darwin.tar.gz"
      sha256 "f00d9253ed9eb7b58068388f969c55706a902a90068db6e808684442549debb5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/novnski/link/releases/download/v0.2.0/link-x86_64-apple-darwin.tar.gz"
      sha256 "488d2081af4329c9ad4d3dd4fd3482936b447ee1bce2e19f6a1092ecffe67f47"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/novnski/link/releases/download/v0.2.0/link-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3110e3c2bffcac8d1c8c556bd3f8ffb5489db446eafe97f0f1383a08ae2e2f8e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/novnski/link/releases/download/v0.2.0/link-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1a7b7d7ed334279033b436d66eb4d3ee773613d5b5d013fac2649d1805414f06"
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
