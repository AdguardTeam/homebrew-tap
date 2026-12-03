class Adyg < Formula
  desc "Small dig-like DNS query CLI tool built on the upstream library"
  homepage "https://github.com/AdguardTeam/DnsLibs"
  license "Apache-2.0"

  # Pinned to the latest release by scripts/update-versions.js, which runs on a
  # schedule (see .github/workflows/update-versions.yml). Do not edit the
  # managed block by hand — run `npm run update-versions` instead.
  # --- BEGIN MANAGED ---
  version "2.11.1"

  url "https://github.com/AdguardTeam/DnsLibs/releases/download/v2.11.1/adyg-v2.11.1-macos-universal.tar.gz"
  sha256 "a1dd24138e5dc48e1268552fcef9b9e81f36dfb0b1d50ca9302b6271a59b5d16"

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/AdguardTeam/DnsLibs/releases/download/v2.11.1/adyg-v2.11.1-linux-aarch64.tar.gz"
      sha256 "f9dff7a3a415c169daf202d7802cca830050d8f721b1c7005e30693750af8457"
    else
      url "https://github.com/AdguardTeam/DnsLibs/releases/download/v2.11.1/adyg-v2.11.1-linux-x86_64.tar.gz"
      sha256 "457d5a81176598d0818e70ab913ea527c6e4d5f577fb454e1a3981e7fc068eb0"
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
