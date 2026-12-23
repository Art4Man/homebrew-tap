class V2rayrCli < Formula
  desc "Terminal-based V2Ray/Xray client"
  homepage "https://art4man.github.io/v2rayR-cli/"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Art4Man/v2rayR-cli/releases/download/v0.2.0/v2rayr-cli-aarch64-apple-darwin.tar.gz"
      sha256 "e815060e33a41b20831edd3dd39a81a3d15a871a0651ca36de4d3ce48833c0de"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Art4Man/v2rayR-cli/releases/download/v0.2.0/v2rayr-cli-x86_64-apple-darwin.tar.gz"
      sha256 "e7f1b8162cc5f9178afe7dfe0618dc8fbb6ce99769fdbf4fe50c6529b2a9cfd1"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Art4Man/v2rayR-cli/releases/download/v0.2.0/v2rayr-cli-aarch64-unknown-linux-musl.tar.gz"
      sha256 "32718dc5011f257029b663fbbb40791daf185df5cc9f3b0bb7e672fc96b58c80"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Art4Man/v2rayR-cli/releases/download/v0.2.0/v2rayr-cli-x86_64-unknown-linux-musl.tar.gz"
      sha256 "51031d47101cc865242a9f1e1b69f65b7c2f4f00e0583ffe94ad744cfaab41a8"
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
