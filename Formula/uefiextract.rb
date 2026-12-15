class Uefiextract < Formula
  desc "Extract and dump UEFI firmware images"
  homepage "https://github.com/LongSoft/UEFITool"
  url "https://github.com/LongSoft/UEFITool/releases/download/A78/UEFIExtract_NE_A78_universal_mac.zip"
  version "A78"
  sha256 "47e4e29b34d7d77a75069016533f9f2b2e294b91fad7522f865fec92e25cd44c"
  license "BSD-2-Clause"

  livecheck do
    url :stable
    regex(/^(A\d+)$/i)
    strategy :github_latest
  end

  depends_on :macos

  def install
    bin.install "UEFIExtract"
  end

  test do
    assert_match "NE alpha #{version.to_s.delete_prefix("A")}", shell_output("#{bin}/UEFIExtract --version")
  end
end
