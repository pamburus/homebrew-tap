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
    root_url "https://github.com/pamburus/homebrew-tap/releases/download/termframe-0.11.2"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "6ce27c0b274f341aa18b946d392f992dbd20faefe534e41495b7af89d5195832"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "a29c4e805ea44edf8e047861b2e34b944b385ceafa4e88c0e1a2e44c2021a47b"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "f4959cc4e6c015670af58e8dea25bd7d64f2ecd6e6a5de4d2ed01abfac62ef29"
    sha256 cellar: :any_skip_relocation, x86_64_linux:      "8c1b4164bfb1d24ed9afb20d127bcfe1af4a6f7d9c9273b68e4320511d2189e5"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/pamburus/termframe/releases/download/v0.11.2/termframe-macos-x86_64.tar.gz"
      sha256 "0e0ea9cba876d9a84d4bad72c0c6b7b63f0ea44fad6ea4c707ae5f9c0fb5b5e2"

      define_method(:install) do
        bin.install "termframe"
        generate_completions_from_executable(bin/"termframe", "--shell-completions")
        (man1/"termframe.1").write Utils.safe_popen_read(bin/"termframe", "--man-page")
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/pamburus/termframe/releases/download/v0.11.2/termframe-macos-arm64.tar.gz"
      sha256 "63f57218387066dfec10b19c33b245770fa67e59535ebd273ef4cdf60a8dcbb0"

      define_method(:install) do
        bin.install "termframe"
        generate_completions_from_executable(bin/"termframe", "--shell-completions")
        (man1/"termframe.1").write Utils.safe_popen_read(bin/"termframe", "--man-page")
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/pamburus/termframe/releases/download/v0.11.2/termframe-linux-x86_64-musl.tar.gz"
      sha256 "a7a75ca4288d318fd073b807186324b6e6b6c42c0909e3513451c5c18d0f9fc7"

      define_method(:install) do
        bin.install "termframe"
        generate_completions_from_executable(bin/"termframe", "--shell-completions")
        (man1/"termframe.1").write Utils.safe_popen_read(bin/"termframe", "--man-page")
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/pamburus/termframe/releases/download/v0.11.2/termframe-linux-arm64-musl.tar.gz"
      sha256 "81da44511856e7a8b888574dc9b1793a4e0823cee32a4d72f60b88d48597e04a"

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
