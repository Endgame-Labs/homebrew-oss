class Understudy < Formula
  desc "A drop-in, CPU-only proxy for System One decision models that learns per-question understudents from the lead's answers"
  homepage "https://github.com/endgame-labs/understudy"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/endgame-labs/understudy/releases/download/v0.4.0/understudy-aarch64-apple-darwin.tar.xz"
      sha256 "d77eee5f594fcfe778b7c72f04dbf37f7641e6e490c654f390bd55477f13b411"
    end
    if Hardware::CPU.intel?
      url "https://github.com/endgame-labs/understudy/releases/download/v0.4.0/understudy-x86_64-apple-darwin.tar.xz"
      sha256 "54bea21d0d1399bcd9d3ab21d2347deafa78c441a382333a69f81aba790d2f46"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/endgame-labs/understudy/releases/download/v0.4.0/understudy-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "fafe3b52a87e9e330e18b64ca34d37a35b353143cd94ddc2cacff8c3c604d843"
    end
    if Hardware::CPU.intel?
      url "https://github.com/endgame-labs/understudy/releases/download/v0.4.0/understudy-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0b4de64e150b54f3a81dc0f684fd2925897a045b18cd207bd54f29a7261cd15e"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin": {},
    "x86_64-unknown-linux-gnu": {}
  }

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
      bin.install "understudy"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "understudy"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "understudy"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "understudy"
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
