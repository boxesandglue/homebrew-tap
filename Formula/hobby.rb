class Hobby < Formula
  desc "Lua scripting tool for SVG vector graphics using Hobby-Knuth curves"
  homepage "https://github.com/boxesandglue/hobby"
  version "0.0.8"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/boxesandglue/hobby/releases/download/v#{version}/hobby-macos-arm64.tar.gz"
      sha256 "92ef33beffdef2e74461bd84f664ba3408be1e361097f6a2b0230e3fb4005758"
    else
      url "https://github.com/boxesandglue/hobby/releases/download/v#{version}/hobby-macos-amd64.tar.gz"
      sha256 "c386a7b0ab96f773611ad6dde13d3c715ef0050d9fdd0624bb0c7d46acfd5754"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/boxesandglue/hobby/releases/download/v#{version}/hobby-linux-arm64.tar.gz"
      sha256 "f89d6bb711c496f3d786b69a7d2cfb987e6db4fc16892c6ccf1817d995415dd4"
    else
      url "https://github.com/boxesandglue/hobby/releases/download/v#{version}/hobby-linux-amd64.tar.gz"
      sha256 "d45fd6fa1629c50f20782d87483843eade203a2dedf108244bd14e3a561fd6c3"
    end
  end

  def install
    bin.install "hobby"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hobby --version")
  end
end
