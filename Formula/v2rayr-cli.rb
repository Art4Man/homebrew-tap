class V2rayrCli < Formula
  desc "Terminal-based V2Ray/Xray client"
  homepage "https://art4man.github.io/v2rayR-cli/"
  version "0.5.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Art4Man/v2rayR-cli/releases/download/v0.5.2/v2rayr-cli-aarch64-apple-darwin.tar.gz"
      sha256 "005b65b28ef041f4e0a16fa69ccc437d1409780b6b4fd9177599b4e2e63cca92"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Art4Man/v2rayR-cli/releases/download/v0.5.2/v2rayr-cli-x86_64-apple-darwin.tar.gz"
      sha256 "fdbe7ed58ca5dac9609f4488b10e85b82119a2f478883117dd32dccc8bf6f543"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Art4Man/v2rayR-cli/releases/download/v0.5.2/v2rayr-cli-aarch64-unknown-linux-musl.tar.gz"
      sha256 "82dc1b95672f91ac7449f263255bc5be5383ff78a26fe091a172d5eb3f50e6a1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Art4Man/v2rayR-cli/releases/download/v0.5.2/v2rayr-cli-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fbc681573c9960d2fb103379d2cdc88a7eea48f269b457a21a4eaaf65c953554"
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
