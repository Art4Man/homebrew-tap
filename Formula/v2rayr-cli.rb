class V2rayrCli < Formula
  desc "Terminal-based V2Ray/Xray client"
  homepage "https://art4man.github.io/v2rayR-cli/"
  version "0.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Art4Man/v2rayR-cli/releases/download/v0.5.0/v2rayr-cli-aarch64-apple-darwin.tar.gz"
      sha256 "f91a0264880ea4c58766f8a27a00e54669ea54741a00a353fb66a3945849d837"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Art4Man/v2rayR-cli/releases/download/v0.5.0/v2rayr-cli-x86_64-apple-darwin.tar.gz"
      sha256 "2211fa1c9dde8f5c5c5f2088ed683f0e5d59f8fad7da755efc2f7f61e0486bd0"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Art4Man/v2rayR-cli/releases/download/v0.5.0/v2rayr-cli-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b6e0cb10c268e0d6a74777a3c9840d460c5c0fe6bb4ee59ddf18fa7a4f665d47"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Art4Man/v2rayR-cli/releases/download/v0.5.0/v2rayr-cli-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5643d9716518f1a1b131b94f835155d02f9b518809bf54a865e04053b5ee7d86"
    end
  end
  license "GPL-3.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-pc-windows-gnu":              {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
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
      bin.install "v2rayr"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "v2rayr"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "v2rayr"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "v2rayr"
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
