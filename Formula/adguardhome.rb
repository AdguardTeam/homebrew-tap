class Adguardhome < Formula
  desc "Network-wide ads and trackers blocking DNS server"
  homepage "https://github.com/AdguardTeam/AdGuardHome"
  license "GPL-3.0"

  # Pinned to the latest release by scripts/update-versions.js, which runs on a
  # schedule (see .github/workflows/update-versions.yml). Do not edit the
  # managed block by hand — run `npm run update-versions` instead.
  # --- BEGIN MANAGED ---
  version "1.0.1"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/AdguardTeam/AdGuardHome/releases/download/v1.0.1/AdGuardHome_darwin_arm64.zip"
      sha256 "3eff4f8a08e7981a9a92dfb37264386ce49f88cb555a53d4c463decdaf14ceae"
    else
      url "https://github.com/AdguardTeam/AdGuardHome/releases/download/v1.0.1/AdGuardHome_darwin_amd64.zip"
      sha256 "831239234c01e1f7f21cdaa36736177ba6f793ea79f23cbab80532dded03bd42"
    end
  elsif Hardware::CPU.arm?
    url "https://github.com/AdguardTeam/AdGuardHome/releases/download/v1.0.1/AdGuardHome_linux_arm64.tar.gz"
    sha256 "65f64d207757b6335a79cae2c4de5576c61d42baefd09486dab4df8102ffd34e"
  else
    url "https://github.com/AdguardTeam/AdGuardHome/releases/download/v1.0.1/AdGuardHome_linux_amd64.tar.gz"
    sha256 "5e5fefff5b3126b38d5669d8a3b60b3f65d5ad94ba7464f84dd9737d8c3cc2f4"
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
