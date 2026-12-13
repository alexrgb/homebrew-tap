class Oxispec < Formula
  desc "OxiSpec command line: linked specs, ADRs and checks for humans and agents"
  homepage "https://github.com/alexrgb/oxispec"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/alexrgb/oxispec/releases/download/v0.3.0/oxispec-aarch64-apple-darwin.tar.xz"
      sha256 "8be7bcfa133f42a7fb7f3811c741b68d5437819ef769eab31ceb3ba1eb7ae535"
    end
    if Hardware::CPU.intel?
      url "https://github.com/alexrgb/oxispec/releases/download/v0.3.0/oxispec-x86_64-apple-darwin.tar.xz"
      sha256 "0659b857e029f877edf1d435e7856fde6c1b0a8daabe2e6075a7b508a998a030"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/alexrgb/oxispec/releases/download/v0.3.0/oxispec-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "4444acabc287b0abe01a0553025e19dc58d9b77ef9b89b9e280f7035863ce23d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/alexrgb/oxispec/releases/download/v0.3.0/oxispec-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d2684e2b0583abd5ee18d46b27c34113ab1286c0a147beb1ce0fcf53a6f9ae5e"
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
