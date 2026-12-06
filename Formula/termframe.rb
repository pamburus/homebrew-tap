class Termframe < Formula
  desc "Terminal output SVG screenshot tool"
  homepage "https://github.com/pamburus/termframe"
  license "MIT"
  head "https://github.com/pamburus/termframe.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v((?:0|[1-9]\d*)(?:\.(?:0|[1-9]\d*)){2})$/i)
  end

  bottle do
    root_url "https://github.com/pamburus/homebrew-tap/releases/download/termframe-0.11.1"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "727a86e428e048c15a4f1514e9f938626bea37798380cb0e44dc1470246853f3"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "4d0f28a2e5948b3440be312adaad3d2c0335de104318854af5acb9dc582096b8"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "82d33002a795bf0122fb8de00bece28d2bad0e9703a77b411fb508a5c1827ca4"
    sha256 cellar: :any_skip_relocation, x86_64_linux:      "9cf1a15ae9706a1d833716ef2d8230ee729dd2f79eb6d90dedc55436bdfeefe5"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/pamburus/termframe/releases/download/v0.11.1/termframe-macos-x86_64.tar.gz"
      sha256 "09b283d27a221814808425d2bc6b2c01e77184f6b1dddf2e832179003dbe86c9"

      define_method(:install) do
        bin.install "termframe"
        generate_completions_from_executable(bin/"termframe", "--shell-completions")
        (man1/"termframe.1").write Utils.safe_popen_read(bin/"termframe", "--man-page")
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/pamburus/termframe/releases/download/v0.11.1/termframe-macos-arm64.tar.gz"
      sha256 "39adde6c85f30c036b92ccdba3a3749c00fe37c0229113aa7d58347661964780"

      define_method(:install) do
        bin.install "termframe"
        generate_completions_from_executable(bin/"termframe", "--shell-completions")
        (man1/"termframe.1").write Utils.safe_popen_read(bin/"termframe", "--man-page")
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/pamburus/termframe/releases/download/v0.11.1/termframe-linux-x86_64-musl.tar.gz"
      sha256 "192286d4d5b2952089d3bc44e13ecd79b3ee1569b9e46fa218f357ef9474c0d6"

      define_method(:install) do
        bin.install "termframe"
        generate_completions_from_executable(bin/"termframe", "--shell-completions")
        (man1/"termframe.1").write Utils.safe_popen_read(bin/"termframe", "--man-page")
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/pamburus/termframe/releases/download/v0.11.1/termframe-linux-arm64-musl.tar.gz"
      sha256 "63bf6377fb1bba077282162b847dec72338bf1869ea34865562734efa48ace97"

      define_method(:install) do
        bin.install "termframe"
        generate_completions_from_executable(bin/"termframe", "--shell-completions")
        (man1/"termframe.1").write Utils.safe_popen_read(bin/"termframe", "--man-page")
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/termframe --version")
  end
end
