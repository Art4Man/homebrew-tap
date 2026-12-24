class V2rayrCli < Formula
  desc "Terminal-based V2Ray/Xray client"
  homepage "https://art4man.github.io/v2rayR-cli/"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Art4Man/v2rayR-cli/releases/download/v0.3.0/v2rayr-cli-aarch64-apple-darwin.tar.gz"
      sha256 "1b4f26c32cde9dbe1fc0b2420a6731d4cb4fb6bffe0297b1e6c7f5cf6ab52815"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Art4Man/v2rayR-cli/releases/download/v0.3.0/v2rayr-cli-x86_64-apple-darwin.tar.gz"
      sha256 "0247d0d7a7b4795fd348122c21345af451bcd985ef4d9371375a2ddc05d55f3c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Art4Man/v2rayR-cli/releases/download/v0.3.0/v2rayr-cli-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ba8a73c5ad8af07dbb591bc5e36953dd729a02c617995ab5c82a110f1fc5541c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Art4Man/v2rayR-cli/releases/download/v0.3.0/v2rayr-cli-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3e1f5614030b091ee89d9f7b7265057f6f654c344da611c3d75e477a94f7edf1"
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
