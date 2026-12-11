class Mailbox < Formula
  desc "Message manager for local commands"
  homepage "https://github.com/canac/mailbox"
  url "https://github.com/canac/mailbox/archive/refs/tags/v0.9.0.tar.gz"
  sha256 "6ca6ae501b1573f27ff68a76b1c0785e7209806461cfc38dd11671ce483d6718"
  license "MIT"

  bottle do
    root_url "https://github.com/canac/homebrew-tap/releases/download/mailbox-0.9.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "b3949337eb4e9fca728a08d0d78261109ad7caa572679cc895b5382881ef615f"
    sha256 cellar: :any,                 x86_64_linux: "6111b95807b3f81d0de938c5795fe3c280d69b54d22f0c68de2d533dc0095d2f"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args

    man1.install Dir["man/man1/*.1"]
    Dir["contrib/completions/*.bash"].each do |path|
      bash_completion.install path => File.basename(path, ".bash")
    end
    zsh_completion.install Dir["contrib/completions/_*"]
    fish_completion.install Dir["contrib/completions/*.fish"]
  end

  test do
    assert_match "bar [foo]", shell_output("#{bin}/mailbox add foo bar --no-color")
  end
end
