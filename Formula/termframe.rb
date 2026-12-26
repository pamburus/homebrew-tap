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
    root_url "https://github.com/pamburus/homebrew-tap/releases/download/termframe-0.12.2"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "abddbc052c9777ec0f966e5e1b1a40f7e423458ddc9d1b83a3e348875e97ad3b"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "e787a9324c4d1aa8cf6906667966e5f91c8f5e357f907a1afb32a6e22875dc15"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "cfd3256526b92ed2bd8b301a6bf8ffac4b02a1d27fb35b23cebed72456e048e6"
    sha256 cellar: :any_skip_relocation, x86_64_linux:      "a53986888ef19381642218d300477840507066f5ae141e2bd7239253a1e4c1a8"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/pamburus/termframe/releases/download/v0.12.2/termframe-macos-x86_64.tar.gz"
      sha256 "7a8e2933d2c1ba4875bae4f4f7237f65bdb19a83d72ed84d21ca6d6f35635794"

      define_method(:install) do
        bin.install "termframe"
        generate_completions_from_executable(bin/"termframe", "--shell-completions")
        (man1/"termframe.1").write Utils.safe_popen_read(bin/"termframe", "--man-page")
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/pamburus/termframe/releases/download/v0.12.2/termframe-macos-arm64.tar.gz"
      sha256 "eef2ba8d7880f513b1f8932c21f03ed5120e6c4c74b30db6cbe978c9eb88aa81"

      define_method(:install) do
        bin.install "termframe"
        generate_completions_from_executable(bin/"termframe", "--shell-completions")
        (man1/"termframe.1").write Utils.safe_popen_read(bin/"termframe", "--man-page")
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/pamburus/termframe/releases/download/v0.12.2/termframe-linux-x86_64-musl.tar.gz"
      sha256 "84cfc50e5747263825ddbcf87abe46fb4c9b5a5ca2768210db39e1eb570cc4ad"

      define_method(:install) do
        bin.install "termframe"
        generate_completions_from_executable(bin/"termframe", "--shell-completions")
        (man1/"termframe.1").write Utils.safe_popen_read(bin/"termframe", "--man-page")
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/pamburus/termframe/releases/download/v0.12.2/termframe-linux-arm64-musl.tar.gz"
      sha256 "aeb31a512ca51f03e8db5a734b5c8eee37bbb6ad50c2f5ff1c0ddd56b42207d4"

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
