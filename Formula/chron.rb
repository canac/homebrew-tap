class Chron < Formula
  desc "Easily run scripts on a schedule"
  homepage "https://github.com/canac/chron"
  url "https://github.com/canac/chron/archive/refs/tags/v0.7.0.tar.gz"
  sha256 "e17d3e2eaf3eed029776848632cf8cf02eade37671a8a0b2147e2a3a073c8fbf"
  license "MIT"

  bottle do
    root_url "https://github.com/canac/homebrew-tap/releases/download/chron-0.7.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "3870624268ec0b35fd6625880d8d5c3cfe1ec55dba4bda6818c98bbdbd33463d"
    sha256 cellar: :any,                 x86_64_linux: "e9ced72fedc7d39777053be0f313c7a4939e039e719d714e9c570e35c8994bdb"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args

    man1.install "man/man1/chron.1"
    bash_completion.install "contrib/completions/chron.bash" => "chron"
    zsh_completion.install "contrib/completions/_chron"
    fish_completion.install "contrib/completions/chron.fish"
  end

  test do
    file1 = testpath/"file1.txt"
    file2 = testpath/"file2.txt"

    (testpath/"chronfile.toml").write <<~EOS
      [jobs.file1]
      command = "touch '#{file1}'"

      [jobs.file2]
      command = "touch '#{file2}'"
      schedule = "* * * * * * *"
    EOS

    fork do
      exec bin/"chron", "run", testpath/"chronfile.toml"
    end
    sleep 2

    assert_path_exists file1
    assert_path_exists file2
  end
end
