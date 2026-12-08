class Adguardhome < Formula
  desc "Network-wide ads and trackers blocking DNS server"
  homepage "https://github.com/AdguardTeam/AdGuardHome"
  license "GPL-3.0"

  # Pinned to the latest release by scripts/update-versions.js, which runs on a
  # schedule (see .github/workflows/update-versions.yml). Do not edit the
  # managed block by hand — run `npm run update-versions` instead.
  # --- BEGIN MANAGED ---
  version "1.0.2"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/AdguardTeam/AdGuardHome/releases/download/v1.0.2/AdGuardHome_darwin_arm64.zip"
      sha256 "f812cfa792abbefbd66aca1296e3b971afe6e980e0628bc89a5b046d41e9ca8b"
    else
      url "https://github.com/AdguardTeam/AdGuardHome/releases/download/v1.0.2/AdGuardHome_darwin_amd64.zip"
      sha256 "51ecd94db5fe05554488c8d5bdb8ac0c98bcb85068914eaf1d9aba29d1ee2f62"
    end
  elsif Hardware::CPU.arm?
    url "https://github.com/AdguardTeam/AdGuardHome/releases/download/v1.0.2/AdGuardHome_linux_arm64.tar.gz"
    sha256 "811d8c8a0ef66cc2950b98b0becf62d2f065b0306d2d8b5fba4f60c763ea0835"
  else
    url "https://github.com/AdguardTeam/AdGuardHome/releases/download/v1.0.2/AdGuardHome_linux_amd64.tar.gz"
    sha256 "65272303eebdbf85f12a752e3c6e779c2761aa77f98ee03f9ff20134314fec2c"
  end
  # --- END MANAGED ---

  def install
    # Homebrew cds into the single top-level directory of the archive.
    bin.install "AdGuardHome"
  end

  test do
    assert_match(/AdGuard Home, version v\d+\.\d+\.\d+/, shell_output("#{bin}/AdGuardHome --version"))
  end
end
