class Oxispec < Formula
  desc "OxiSpec command line: linked specs, ADRs and checks for humans and agents"
  homepage "https://github.com/alexrgb/oxispec"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/alexrgb/oxispec/releases/download/v0.1.0/oxispec-aarch64-apple-darwin.tar.xz"
      sha256 "2a81a91bf2fefe2fe63211c918118760429adf91ce70505e485f0360b7087c44"
    end
    if Hardware::CPU.intel?
      url "https://github.com/alexrgb/oxispec/releases/download/v0.1.0/oxispec-x86_64-apple-darwin.tar.xz"
      sha256 "ad8ae035d94f4da34022fc87c350edaec556959510fc4a8a0a435e6e551d1274"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/alexrgb/oxispec/releases/download/v0.1.0/oxispec-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "4933c89f6c9df7387ffe28e17d556033911c38fafe770332e48151e9c0a58228"
    end
    if Hardware::CPU.intel?
      url "https://github.com/alexrgb/oxispec/releases/download/v0.1.0/oxispec-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b687fd803fa3c135a2a8f8eccc31b77b3a4939143a7572ec8481d4d9c46a6b19"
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
      bin.install "oxispec"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "oxispec"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "oxispec"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "oxispec"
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
