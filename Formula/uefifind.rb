class Uefifind < Formula
  desc "Search UEFI firmware images for byte patterns"
  homepage "https://github.com/LongSoft/UEFITool"
  url "https://github.com/LongSoft/UEFITool/releases/download/A78/UEFIFind_NE_A78_universal_mac.zip"
  version "A78"
  sha256 "36d68f90c07e49908917d044b78e9fe6961bb848a766032550f70b5171ea8948"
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
