class Mailbox < Formula
  desc "Message manager for local commands"
  homepage "https://github.com/canac/mailbox"
  url "https://github.com/canac/mailbox/archive/refs/tags/v0.9.1.tar.gz"
  sha256 "46c7b59ede064b85a1e622d6e7422b25edb9ef3260e4cea359b5e3bfa1176134"
  license "MIT"

  bottle do
    root_url "https://github.com/canac/homebrew-tap/releases/download/mailbox-0.9.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "e2693ef989afe7ac5468284329039ffd89d63f130d8cf86d210c4df179d1c527"
    sha256 cellar: :any,                 x86_64_linux: "2d4357bede658741cc979383b7d2aed0123fe923ed7dc37e8220d62876a1234f"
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
