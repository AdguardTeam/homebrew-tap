class Adyg < Formula
  desc "Small dig-like DNS query CLI tool built on the upstream library"
  homepage "https://github.com/AdguardTeam/DnsLibs"
  license "Apache-2.0"

  # Pinned to the latest release by scripts/update-versions.js, which runs on a
  # schedule (see .github/workflows/update-versions.yml). Do not edit the
  # managed block by hand — run `npm run update-versions` instead.
  # --- BEGIN MANAGED ---
  version "2.11.2"

  url "https://github.com/AdguardTeam/DnsLibs/releases/download/v2.11.2/adyg-v2.11.2-macos-universal.tar.gz"
  sha256 "22022cdd7b13fe30e1381fb60702b5d6e014b14b91ec692ca92c29f29d3784b8"

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/AdguardTeam/DnsLibs/releases/download/v2.11.2/adyg-v2.11.2-linux-aarch64.tar.gz"
      sha256 "2d124a6da04c37c265b30d8b66a74d7544cb257a2964d2ec0406a56689e98524"
    else
      url "https://github.com/AdguardTeam/DnsLibs/releases/download/v2.11.2/adyg-v2.11.2-linux-x86_64.tar.gz"
      sha256 "120ce3834ea447ca3e5813d77969a4f35ecd8cf6e881632ecc0dd7eb393716c6"
    end
  end
  # --- END MANAGED ---

  def install
    bin.install "adyg"
  end

  test do
    assert_match(/adyg \d+(\.\d+)+/, shell_output("#{bin}/adyg -v"))
  end
end
