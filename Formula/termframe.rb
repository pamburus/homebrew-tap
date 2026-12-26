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
    root_url "https://github.com/pamburus/homebrew-tap/releases/download/termframe-0.12.1"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "20e480258e67ed2a619898e11505b0c0aae63aa916d6103e0d31c02fb2bc7c5d"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "a77b2c03ad2d67d55fb0b5a3652641b47ae1e4e13fdd1c3e15a4aed39663cfcb"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "2ff93f7dc743434f68dda0da04c0b11c354dd9c1eef0dc7b98d241f092c013fb"
    sha256 cellar: :any_skip_relocation, x86_64_linux:      "a1e0a7c2587c2a1aae887e488e215e44a3f6d92c2cea856357234300bd0ba70b"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/pamburus/termframe/releases/download/v0.12.1/termframe-macos-x86_64.tar.gz"
      sha256 "0a5481f998383633aab97e6e5be453a0b36509593a0b4866cafcf9d713f7850b"

      define_method(:install) do
        bin.install "termframe"
        generate_completions_from_executable(bin/"termframe", "--shell-completions")
        (man1/"termframe.1").write Utils.safe_popen_read(bin/"termframe", "--man-page")
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/pamburus/termframe/releases/download/v0.12.1/termframe-macos-arm64.tar.gz"
      sha256 "ed23d04c74c5be0d7a96d5f2aa8aa96742a14dc979ec8b770022b997fb5c20ab"

      define_method(:install) do
        bin.install "termframe"
        generate_completions_from_executable(bin/"termframe", "--shell-completions")
        (man1/"termframe.1").write Utils.safe_popen_read(bin/"termframe", "--man-page")
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/pamburus/termframe/releases/download/v0.12.1/termframe-linux-x86_64-musl.tar.gz"
      sha256 "1121720a0afb8b1b9334dbb434744a4b47cc705b9c090895d2039038dc4887dc"

      define_method(:install) do
        bin.install "termframe"
        generate_completions_from_executable(bin/"termframe", "--shell-completions")
        (man1/"termframe.1").write Utils.safe_popen_read(bin/"termframe", "--man-page")
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/pamburus/termframe/releases/download/v0.12.1/termframe-linux-arm64-musl.tar.gz"
      sha256 "23ff4c0f84a97f81ef08a47eef9221fd2921de65f7a3d6f6f8c43625fb40afe2"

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
