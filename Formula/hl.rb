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
    root_url "https://github.com/pamburus/homebrew-tap/releases/download/hl-0.36.7"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "e238ddeac39c75269f08c1f7cab0f4a34ed0371ab1c72c0caa9e91fc74e6e550"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "3b7fbb9dc88824474b26ad06012f4e0a17209f8904967f9d3850c36ccfa810f9"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "94f73418ec8c779a5d0263486825bac620f4826669ce894c091bf2f20a7d6c4e"
    sha256 cellar: :any_skip_relocation, x86_64_linux:      "8ce1ae52acc01a4663781e2991636e2c4312a26af4edaa8b863ce7b688df96ce"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/pamburus/hl/releases/download/v0.36.7/hl-macos-x86_64.tar.gz"
      sha256 "ef70fe27a584a955c39adae2349fc411c891f3c95513b6060d4304a30b924460"

      define_method(:install) do
        bin.install "hl"
        generate_completions_from_executable(bin/"hl", "--shell-completions")
        (man1/"hl.1").write Utils.safe_popen_read(bin/"hl", "--man-page")
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/pamburus/hl/releases/download/v0.36.7/hl-macos-arm64.tar.gz"
      sha256 "48ad9a0dbc2c75fdd57869f6f0324a24d4aac761d3ef35cca5af9555937d44b3"

      define_method(:install) do
        bin.install "hl"
        generate_completions_from_executable(bin/"hl", "--shell-completions")
        (man1/"hl.1").write Utils.safe_popen_read(bin/"hl", "--man-page")
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/pamburus/hl/releases/download/v0.36.7/hl-linux-x86_64-musl.tar.gz"
      sha256 "5112e9d8d2e2cf28fbef812fe284f3774f01446ce5b8e602e2dc9f35a3af8de6"

      define_method(:install) do
        bin.install "hl"
        generate_completions_from_executable(bin/"hl", "--shell-completions")
        (man1/"hl.1").write Utils.safe_popen_read(bin/"hl", "--man-page")
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/pamburus/hl/releases/download/v0.36.7/hl-linux-arm64-musl.tar.gz"
      sha256 "4f7fbe1cc1d5387f48fe4dea038850522171a04173eae39b8efd324d4ccc94bf"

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
