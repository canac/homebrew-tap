class Kaw < Formula
  desc "Transform stdin like awk but with expressions written in JavaScript"
  homepage "https://github.com/canac/kaw"
  url "https://github.com/canac/kaw/archive/refs/tags/v0.1.10.tar.gz"
  sha256 "3b223200b5459a2f57e1ee90cec16510819688cf2998a8718db3114c1ea6eaf4"
  license "MIT"

  bottle do
    root_url "https://github.com/canac/homebrew-tap/releases/download/kaw-0.1.10"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "14f671ded82df6198c7f40d626a2cc86b48b4c6749ca3671a9d9ac22c0cf36d5"
    sha256 cellar: :any,                 x86_64_linux: "f4227395cdd12e92bf5e56a95cf1bc888ee39a46c377ec1d889d6f23dd0ed100"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    output = pipe_output("#{bin}/kaw 'stdin.take(1)'", "1\n2\n3\n")
    assert_equal "1\n", output
  end
end
