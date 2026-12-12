class Oxispec < Formula
  desc "OxiSpec command line: linked specs, ADRs and checks for humans and agents"
  homepage "https://github.com/alexrgb/oxispec"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/alexrgb/oxispec/releases/download/v0.2.0/oxispec-aarch64-apple-darwin.tar.xz"
      sha256 "b32747ea2b1b2839043b867f05ec2daee53eea3e896f7736d20e10f4e6dab07c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/alexrgb/oxispec/releases/download/v0.2.0/oxispec-x86_64-apple-darwin.tar.xz"
      sha256 "3f43c8544750d339cd6036d1a040f32b3905524c2082868a4bdba143597693db"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/alexrgb/oxispec/releases/download/v0.2.0/oxispec-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ab675c0104ebd4da15d55aef2eacf191b96fcc7edb7deeb7dcff6ff079692359"
    end
    if Hardware::CPU.intel?
      url "https://github.com/alexrgb/oxispec/releases/download/v0.2.0/oxispec-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "90b0fae9378109f4ed01df630254d31f1d0da37e4ef909dc00b99865d1310302"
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
