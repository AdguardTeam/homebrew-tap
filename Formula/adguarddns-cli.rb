class AdguarddnsCli < Formula
  desc "AdGuard DNS command-line interface"
  homepage "https://github.com/AdguardTeam/AdGuardDNSCLI"
  license "Apache-2.0"

  # Pinned to the latest release by scripts/update-versions.js, which runs on a
  # schedule (see .github/workflows/update-versions.yml). Do not edit the
  # managed block by hand — run `npm run update-versions` instead.
  # --- BEGIN MANAGED ---
  version "0.2.2"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/AdguardTeam/AdGuardDNSCLI/releases/download/v0.2.2/AdGuardDNSCLI_darwin_arm64.zip"
      sha256 "65b82aea210681d4048e0be4fcc1edb8db135d5dba2df09d429b567e6aa7a275"
    else
      url "https://github.com/AdguardTeam/AdGuardDNSCLI/releases/download/v0.2.2/AdGuardDNSCLI_darwin_amd64.zip"
      sha256 "f2c01ab0aeebf520b279701005fcf6d82a91948f0702272eba0a98a9819c9965"
    end
  elsif Hardware::CPU.arm?
    url "https://github.com/AdguardTeam/AdGuardDNSCLI/releases/download/v0.2.2/AdGuardDNSCLI_linux_arm64.tar.gz"
    sha256 "1c2cc408abf91b7e5470830e639966148f6068cd26c42fb29423ec3b60d7e568"
  else
    url "https://github.com/AdguardTeam/AdGuardDNSCLI/releases/download/v0.2.2/AdGuardDNSCLI_linux_amd64.tar.gz"
    sha256 "f4c275beeddef3a7f52c5a32c0f9c9a64c4bd0f079ea287bc40e4109cd714f70"
  end
  # --- END MANAGED ---

  def install
    # Homebrew cds into the single top-level directory of the archive.
    bin.install "adguarddns-cli"
  end

  test do
    assert_match(/v\d+\.\d+\.\d+/, shell_output("#{bin}/adguarddns-cli --version"))
  end
end
