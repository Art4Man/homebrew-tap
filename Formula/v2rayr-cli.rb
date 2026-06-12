class V2rayrCli < Formula
  desc "Terminal-based V2Ray/Xray client"
  homepage "https://github.com/Art4Man/v2rayR-cli"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Art4Man/v2rayR-cli/releases/download/v0.1.0/v2rayr-cli-aarch64-apple-darwin.tar.xz"
      sha256 "951d8b11c5bad9681ded648cfb7923dced41e6be67b309fc79338d7c81506dca"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Art4Man/v2rayR-cli/releases/download/v0.1.0/v2rayr-cli-x86_64-apple-darwin.tar.xz"
      sha256 "1605a3b7881e9aa95090fc03f76134ce4c12b91932f128ea7fd02241356a1022"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Art4Man/v2rayR-cli/releases/download/v0.1.0/v2rayr-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "705de442edaf00b9c29a3907809da9f57619ff78fc80f47ca48c00bfbcbed66c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Art4Man/v2rayR-cli/releases/download/v0.1.0/v2rayr-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "32a93eef669fc78c73b0519b7ef8ebeed288224217d23a061be8ae012c2ee98a"
    end
  end
  license "GPL-3.0"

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
    bin.install "v2rayr" if OS.mac? && Hardware::CPU.arm?
    bin.install "v2rayr" if OS.mac? && Hardware::CPU.intel?
    bin.install "v2rayr" if OS.linux? && Hardware::CPU.arm?
    bin.install "v2rayr" if OS.linux? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
