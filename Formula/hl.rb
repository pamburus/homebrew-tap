class Hl < Formula
  desc "Log viewer for JSON and logfmt logs"
  homepage "https://github.com/pamburus/hl"
  license "MIT"
  head "https://github.com/pamburus/hl.git", branch: "master"

  livecheck do
    url :stable
    regex(/^v((?:0|[1-9]\d*)(?:\.(?:0|[1-9]\d*)){2})$/i)
  end

  bottle do
    root_url "https://github.com/pamburus/homebrew-tap/releases/download/hl-0.36.8"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "485c1da36365bb484a90e8e731d6924cde1876878de660e6a514a5e99052b718"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "6118cffa65647bc89965215d2ff6ad2d90347f07b68f4294e4dcc3fa0625f2fe"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "1b9b3767f67a29e0bfc5b3f7c40db04217204293f3c581cf7437ea9fd7dd4c2e"
    sha256 cellar: :any_skip_relocation, x86_64_linux:      "2afe725681ec3633305558237f81e27712f5f56b4cf04ff1afc0c7ca6cb40655"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/pamburus/hl/releases/download/v0.36.8/hl-macos-x86_64.tar.gz"
      sha256 "a7a665119a042dfbd9f0134484e865af9d62838df4682fa4acc4f95acafe0a96"

      define_method(:install) do
        bin.install "hl"
        generate_completions_from_executable(bin/"hl", "--shell-completions")
        (man1/"hl.1").write Utils.safe_popen_read(bin/"hl", "--man-page")
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/pamburus/hl/releases/download/v0.36.8/hl-macos-arm64.tar.gz"
      sha256 "5a2df69a1da0171af6d63dcb9c05bff3fa842d34888df4e58b7816801c0722f2"

      define_method(:install) do
        bin.install "hl"
        generate_completions_from_executable(bin/"hl", "--shell-completions")
        (man1/"hl.1").write Utils.safe_popen_read(bin/"hl", "--man-page")
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/pamburus/hl/releases/download/v0.36.8/hl-linux-x86_64-musl.tar.gz"
      sha256 "15d4daf92b9e8b21ca7b98e0551937b41ce2dd97588532acb4e05fd88c0cd782"

      define_method(:install) do
        bin.install "hl"
        generate_completions_from_executable(bin/"hl", "--shell-completions")
        (man1/"hl.1").write Utils.safe_popen_read(bin/"hl", "--man-page")
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/pamburus/hl/releases/download/v0.36.8/hl-linux-arm64-musl.tar.gz"
      sha256 "9bccbc82268cd3f184e1f0ecf1411f8ea7dcbf25f5941322890fed9f9aeb369c"

      define_method(:install) do
        bin.install "hl"
        generate_completions_from_executable(bin/"hl", "--shell-completions")
        (man1/"hl.1").write Utils.safe_popen_read(bin/"hl", "--man-page")
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hl --version")
  end
end
