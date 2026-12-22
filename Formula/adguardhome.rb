class Adguardhome < Formula
  desc "Network-wide ads and trackers blocking DNS server"
  homepage "https://github.com/AdguardTeam/AdGuardHome"
  license "GPL-3.0"

  # Pinned to the latest release by scripts/update-versions.js, which runs on a
  # schedule (see .github/workflows/update-versions.yml). Do not edit the
  # managed block by hand — run `npm run update-versions` instead.
  # --- BEGIN MANAGED ---
  version "1.0.3"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/AdguardTeam/AdGuardHome/releases/download/v1.0.3/AdGuardHome_darwin_arm64.zip"
      sha256 "50f5f09d8779ec8330ccd5a2070e398ef848fe35fe25b975d4873d1e977ccbe7"
    else
      url "https://github.com/AdguardTeam/AdGuardHome/releases/download/v1.0.3/AdGuardHome_darwin_amd64.zip"
      sha256 "48d33be494af730cd79f774ab45c8e77a77c10f91bc7a81cc5fad186253e890a"
    end
  elsif Hardware::CPU.arm?
    url "https://github.com/AdguardTeam/AdGuardHome/releases/download/v1.0.3/AdGuardHome_linux_arm64.tar.gz"
    sha256 "87ccc0d235f4d6b1746ca173d4df9e6badda0a03ff91c499c4bf6d2df78cee45"
  else
    url "https://github.com/AdguardTeam/AdGuardHome/releases/download/v1.0.3/AdGuardHome_linux_amd64.tar.gz"
    sha256 "a0c599480f511178abec1fe1c05a7a7656a9772611618f1968243bd62ccabd2e"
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
