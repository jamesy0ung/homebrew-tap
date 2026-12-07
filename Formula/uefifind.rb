class Uefifind < Formula
  desc "Search UEFI firmware images for byte patterns"
  homepage "https://github.com/LongSoft/UEFITool"
  url "https://github.com/LongSoft/UEFITool/releases/download/A77/UEFIFind_NE_A77_universal_mac.zip"
  version "A77"
  sha256 "518dd146e07ea5d66a1080d417aeb6e6171b48e6a629cda3c2a3f9a8be9d4f2e"
  license "BSD-2-Clause"

  livecheck do
    url :stable
    regex(/^(A\d+)$/i)
    strategy :github_latest
  end

  depends_on :macos

  def install
    bin.install "UEFIFind"
  end

  test do
    assert_match "NE alpha #{version.to_s.delete_prefix("A")}", shell_output("#{bin}/UEFIFind --version")
  end
end
