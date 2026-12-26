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
    root_url "https://github.com/pamburus/homebrew-tap/releases/download/termframe-0.13.0"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "bff6a2730c82eb27f1c22b2cc7edeb0a9445e8063b6a4d8d0d10ab07b1eef967"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "af802978b0d8fd560a1fbd6278718badb1991e411d3cf1a3eeeda3fe4f741f5f"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "dc8ed8d2600ccbc358635f9d14ccbcf743d3b80752757772286576bb76f84424"
    sha256 cellar: :any_skip_relocation, x86_64_linux:      "92a975d3d30186193067e79782a46c8271cacb9b0e24c73c02e0127afa77d1c2"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/pamburus/termframe/releases/download/v0.13.0/termframe-macos-x86_64.tar.gz"
      sha256 "e33b9d1acfc271bbc594a3c190007714af6f71697a7bd9b35b0a7aadf8e2d21c"

      define_method(:install) do
        bin.install "termframe"
        generate_completions_from_executable(bin/"termframe", "--shell-completions")
        (man1/"termframe.1").write Utils.safe_popen_read(bin/"termframe", "--man-page")
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/pamburus/termframe/releases/download/v0.13.0/termframe-macos-arm64.tar.gz"
      sha256 "580c4251c130eda923a8ecb098c902d4c8343b207a4c5d4a6116dae5ca4d968a"

      define_method(:install) do
        bin.install "termframe"
        generate_completions_from_executable(bin/"termframe", "--shell-completions")
        (man1/"termframe.1").write Utils.safe_popen_read(bin/"termframe", "--man-page")
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/pamburus/termframe/releases/download/v0.13.0/termframe-linux-x86_64-musl.tar.gz"
      sha256 "5cc62118abc68b5d22f9e8b2000651ebc0bd3b17b3357c1bf3d32a57ca90dd16"

      define_method(:install) do
        bin.install "termframe"
        generate_completions_from_executable(bin/"termframe", "--shell-completions")
        (man1/"termframe.1").write Utils.safe_popen_read(bin/"termframe", "--man-page")
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/pamburus/termframe/releases/download/v0.13.0/termframe-linux-arm64-musl.tar.gz"
      sha256 "f1d3fcba0a278998f562d314733fc6c91cbeba2f0d741ca437f73e8dbf9f3e86"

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
