class OxispecEmbed < Formula
  desc "Makes the vectors for OxiSpec search: reads JSON lines of texts, asks a model, writes JSON lines of vectors"
  homepage "https://github.com/alexrgb/oxispec"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/alexrgb/oxispec/releases/download/v0.3.0/oxispec-embed-aarch64-apple-darwin.tar.xz"
      sha256 "07d8714ae0c84f6740f61d51484b47e32cf76a01336dbba30a805d20773c7a76"
    end
    if Hardware::CPU.intel?
      url "https://github.com/alexrgb/oxispec/releases/download/v0.3.0/oxispec-embed-x86_64-apple-darwin.tar.xz"
      sha256 "d644ac68c413f8f0b253440b76af980a1fa9e48c86cc0881a7bbdb446d0dd583"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/alexrgb/oxispec/releases/download/v0.3.0/oxispec-embed-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "cfaeb5da809c37002a59c0a7c9cdbcf720349dbdfc58d7de8c96fcec17a14db8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/alexrgb/oxispec/releases/download/v0.3.0/oxispec-embed-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a5dcba398abe4e6f1f74715694962bab3d3a10d968a8d3a93effd3e4aee07c04"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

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
      bin.install "oxispec-embed"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "oxispec-embed"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "oxispec-embed"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "oxispec-embed"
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
