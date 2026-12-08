class Oura < Formula
  desc "The tail of Cardano"
  homepage "https://github.com/txpipe/oura"
  version "2.3.1"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/txpipe/oura/releases/download/v2.3.1/oura-aarch64-apple-darwin.tar.xz"
    sha256 "a8eaa581a186fa1c7142c3d2a5c75a8b845d8b6e4150cef62003e7483d1e480e"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/txpipe/oura/releases/download/v2.3.1/oura-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "bc93c7f8ad64f630ff9501c0ae4eecf8ac5a99c58e25a64c503d7203693bb0c1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/txpipe/oura/releases/download/v2.3.1/oura-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "285fca3e661d493662cd4964b90d299d1299fd925a7f0ccde351d1a584855421"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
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
      bin.install "oura"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "oura"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "oura"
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
