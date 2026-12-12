class OxispecEmbed < Formula
  desc "Makes the vectors for OxiSpec search: reads JSON lines of texts, asks a model, writes JSON lines of vectors"
  homepage "https://github.com/alexrgb/oxispec"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/alexrgb/oxispec/releases/download/v0.2.0/oxispec-embed-aarch64-apple-darwin.tar.xz"
      sha256 "577b5b1aa4ea2ee391ef4877347468007c686523c3914c17f8faf373b316b2e8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/alexrgb/oxispec/releases/download/v0.2.0/oxispec-embed-x86_64-apple-darwin.tar.xz"
      sha256 "d069d17485243d4193e894c1af1ad23b7d411648e0e2213c159bdc06149a9b63"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/alexrgb/oxispec/releases/download/v0.2.0/oxispec-embed-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "1c18ffa082997debdb32e67919f5f8a9a70089a24cae1daaa0676cd0280ddf60"
    end
    if Hardware::CPU.intel?
      url "https://github.com/alexrgb/oxispec/releases/download/v0.2.0/oxispec-embed-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "647ebdd80240c5db04b409f4440d7db6f8bfec1e5c95e0dbfd07f3786b852769"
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
