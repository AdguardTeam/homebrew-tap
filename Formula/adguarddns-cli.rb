class AdguarddnsCli < Formula
  desc "AdGuard DNS command-line interface"
  homepage "https://github.com/AdguardTeam/AdGuardDNSCLI"
  license "Apache-2.0"

  # Pinned to the latest release by scripts/update-versions.js, which runs on a
  # schedule (see .github/workflows/update-versions.yml). Do not edit the
  # managed block by hand — run `npm run update-versions` instead.
  # --- BEGIN MANAGED ---
  version "0.2.3"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/AdguardTeam/AdGuardDNSCLI/releases/download/v0.2.3/AdGuardDNSCLI_darwin_arm64.zip"
      sha256 "7f4ee57a286e2264f948ee67e2b069c3616a169828ae53460d91fe3a4ffc75b2"
    else
      url "https://github.com/AdguardTeam/AdGuardDNSCLI/releases/download/v0.2.3/AdGuardDNSCLI_darwin_amd64.zip"
      sha256 "0801287d1258068f81a7cce4b01dd2b0b0bc0e3c63b24fad9f7954a6d35f1d82"
    end
  elsif Hardware::CPU.arm?
    url "https://github.com/AdguardTeam/AdGuardDNSCLI/releases/download/v0.2.3/AdGuardDNSCLI_linux_arm64.tar.gz"
    sha256 "72d47e57bd7e8c72c8152659ea9d3aed07e0a6fbc8e81a52b9182b4d243a43f1"
  else
    url "https://github.com/AdguardTeam/AdGuardDNSCLI/releases/download/v0.2.3/AdGuardDNSCLI_linux_amd64.tar.gz"
    sha256 "68f76cb7ce77e96ea74949e0dca7c3082d835ca016c927c15d7ced5c9c5056b1"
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
