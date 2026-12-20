class Xts < Formula
  desc "XML-based PDF typesetting system"
  homepage "https://github.com/speedata/xts"
  version "0.1.23"
  license "AGPL-3.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/speedata/xts/releases/download/v#{version}/xts-macos-arm64.zip"
      sha256 "02ce2bae0558ab8403c9229ed292d2a7f108c37d591910f09cae57f607fe1e7b"
    else
      url "https://github.com/speedata/xts/releases/download/v#{version}/xts-macos-amd64.zip"
      sha256 "ba06fef9a43c49adcea3247d5f8cdd36fb757c1e8bcb69decb2f0e8d0f27a5f3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/speedata/xts/releases/download/v#{version}/xts-linux-arm64.tar.gz"
      sha256 "6514212582416e7ca21567d85c3d3b4b2211fc7c7a050a6a75de3a8d54e1703b"
    else
      url "https://github.com/speedata/xts/releases/download/v#{version}/xts-linux-amd64.tar.gz"
      sha256 "38e6aa5911e88e3a65c69dff05203315a93744b0159b8abe3dc9fb0a98d8d7f9"
    end
  end

  def install
    bin.install "xts"
    (share/"xts/schema").install Dir["schema/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xts version")
  end
end
