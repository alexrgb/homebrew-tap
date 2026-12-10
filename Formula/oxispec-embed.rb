class OxispecEmbed < Formula
  desc "Makes the vectors for OxiSpec search: reads JSON lines of texts, asks a model, writes JSON lines of vectors"
  homepage "https://github.com/alexrgb/oxispec"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/alexrgb/oxispec/releases/download/v0.1.0/oxispec-embed-aarch64-apple-darwin.tar.xz"
      sha256 "5187444a7896692ca1621f85600d563817c1bc3ca888d4cbe95f72f4d318cb05"
    end
    if Hardware::CPU.intel?
      url "https://github.com/alexrgb/oxispec/releases/download/v0.1.0/oxispec-embed-x86_64-apple-darwin.tar.xz"
      sha256 "18da10aa1207d6e3f728aa538e2662a738360ed532573fede49f2f86003e68cd"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/alexrgb/oxispec/releases/download/v0.1.0/oxispec-embed-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d0ea96aeb797a3238eff366ad4f2b100a11925cc810d584c2e6088a07134b095"
    end
    if Hardware::CPU.intel?
      url "https://github.com/alexrgb/oxispec/releases/download/v0.1.0/oxispec-embed-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "569b9439f81f694b7514de01d512f7c30d5c155417fbe70502e7726576b83140"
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
