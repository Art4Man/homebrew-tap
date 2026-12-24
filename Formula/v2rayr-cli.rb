class V2rayrCli < Formula
  desc "Terminal-based V2Ray/Xray client"
  homepage "https://art4man.github.io/v2rayR-cli/"
  version "0.3.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Art4Man/v2rayR-cli/releases/download/v0.3.1/v2rayr-cli-aarch64-apple-darwin.tar.gz"
      sha256 "f8975d70fa6913b51428d2ff3caea6e7b3f8b5792907287e1e2a009f0dfff4ee"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Art4Man/v2rayR-cli/releases/download/v0.3.1/v2rayr-cli-x86_64-apple-darwin.tar.gz"
      sha256 "6a048a7a235c9813398836f7222ae68bf895c6ac5840ae5e4db52d81a79b7b4e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Art4Man/v2rayR-cli/releases/download/v0.3.1/v2rayr-cli-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7c07681ffe4d44bbe8f8b717a530ab65b5785374a4a9d45ca3617e1c65b0fdea"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Art4Man/v2rayR-cli/releases/download/v0.3.1/v2rayr-cli-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b1f986d2ef8931f95db57f57704cf6eb1be5f97cbe04f8ef5afdbee2c8200fbf"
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
