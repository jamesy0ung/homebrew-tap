class Uefiextract < Formula
  desc "Extract and dump UEFI firmware images"
  homepage "https://github.com/LongSoft/UEFITool"
  url "https://github.com/LongSoft/UEFITool/releases/download/A77/UEFIExtract_NE_A77_universal_mac.zip"
  version "A77"
  sha256 "622066b60b5918282b60397af62416dc7b68352e4882bd07f798199c8cc5e8c4"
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
