class Ifrextractor < Formula
  desc "Extract UEFI Internal Form Representation (IFR) into human-readable text"
  homepage "https://github.com/LongSoft/IFRExtractor-RS"
  url "https://github.com/LongSoft/IFRExtractor-RS/releases/download/v1.7.0/ifrextractor_1.7.0_macos.zip"
  sha256 "76af68920abc2133ad188bf692907f46b07e5673ae5ecd1d54d4ba06b4f99651"
  license "BSD-2-Clause"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on :macos

  def install
    bin.install "ifrextractor"
  end

  test do
    assert_match "IFRExtractor RS v#{version}", shell_output(bin/"ifrextractor", 1)
  end
end
