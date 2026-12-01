class Understudy < Formula
  desc "A drop-in, CPU-only proxy for System One decision models that learns per-question understudents from the lead's answers"
  homepage "https://github.com/endgame-labs/understudy"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/endgame-labs/understudy/releases/download/v0.1.1/understudy-aarch64-apple-darwin.tar.xz"
      sha256 "3488b5a0aed596fac8dba27e2312c7d1e73d4b041e6c835e6bf576945ba85dad"
    end
    if Hardware::CPU.intel?
      url "https://github.com/endgame-labs/understudy/releases/download/v0.1.1/understudy-x86_64-apple-darwin.tar.xz"
      sha256 "68f510fe5026260f99bb19e065e7c6b518d331f1ba979a04af7ce911913ef3dc"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/endgame-labs/understudy/releases/download/v0.1.1/understudy-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "52d664dd40be74ee1187bd0750d9d0992523e7e51c56fe4e4519fe3bbed8eb69"
    end
    if Hardware::CPU.intel?
      url "https://github.com/endgame-labs/understudy/releases/download/v0.1.1/understudy-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "939d59b4ab8bea09c96ec6760796404b73129d4f6d31c7cd71c70da440fe8e9a"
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
