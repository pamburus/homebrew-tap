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
    root_url "https://github.com/pamburus/homebrew-tap/releases/download/termframe-0.12.0"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "b8b50dab27658ebaaee57c4ae189bcaa1effd49a8cb13ab41220d0bb83424162"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "c089b8a3ac88f0d8847241e4692cd1fb552259893118fdbdbabbf2ac60ea6d29"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "981f35e6acf61aa5057791cc4760f41121b3e82838ba46f6a42760317b26e802"
    sha256 cellar: :any_skip_relocation, x86_64_linux:      "def32e0eca170e9eade9a5588056f7dbc90b6967358287be1547ebac0a6b4c43"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/pamburus/termframe/releases/download/v0.12.0/termframe-macos-x86_64.tar.gz"
      sha256 "80acd65a8f5f9074bd202ac2f0e4c56a06b7166213955b368c01def628290e18"

      define_method(:install) do
        bin.install "termframe"
        generate_completions_from_executable(bin/"termframe", "--shell-completions")
        (man1/"termframe.1").write Utils.safe_popen_read(bin/"termframe", "--man-page")
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/pamburus/termframe/releases/download/v0.12.0/termframe-macos-arm64.tar.gz"
      sha256 "463a0f7bd29dab4896dd0c36844f2ab9f9a2070cb6b9b0383064148d6acf413c"

      define_method(:install) do
        bin.install "termframe"
        generate_completions_from_executable(bin/"termframe", "--shell-completions")
        (man1/"termframe.1").write Utils.safe_popen_read(bin/"termframe", "--man-page")
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/pamburus/termframe/releases/download/v0.12.0/termframe-linux-x86_64-musl.tar.gz"
      sha256 "4fe38fe46477aec82b0b09ea21aebda48fece7f8b04462dc372930877de30582"

      define_method(:install) do
        bin.install "termframe"
        generate_completions_from_executable(bin/"termframe", "--shell-completions")
        (man1/"termframe.1").write Utils.safe_popen_read(bin/"termframe", "--man-page")
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/pamburus/termframe/releases/download/v0.12.0/termframe-linux-arm64-musl.tar.gz"
      sha256 "1b7fddacf39a496d5d76721dc77d4b10f46cca9dd1bd614ecd9af2eb426dda58"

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
