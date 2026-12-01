class Understudy < Formula
  desc "A drop-in, CPU-only proxy for System One decision models that learns per-question understudents from the lead's answers"
  homepage "https://github.com/endgame-labs/understudy"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/endgame-labs/understudy/releases/download/v0.3.0/understudy-aarch64-apple-darwin.tar.xz"
      sha256 "c240b66b96e414968d5b422982680186bf23295800c3e0ae2383c44660319ab8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/endgame-labs/understudy/releases/download/v0.3.0/understudy-x86_64-apple-darwin.tar.xz"
      sha256 "12f1504969ee0a4ddfd0b4916628bcac25592540341120893d8a7bb1569b18fb"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/endgame-labs/understudy/releases/download/v0.3.0/understudy-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "fcd71a51536573810069bccccb64f384c0cd8f35e88f4637db25020441b74d21"
    end
    if Hardware::CPU.intel?
      url "https://github.com/endgame-labs/understudy/releases/download/v0.3.0/understudy-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ca5f8dd51bb0ae23fc5be201061d21e58d2ad2ecba8efb5197640d14d86d38eb"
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
