class AdguardvpnCli < Formula
  desc "Command-line interface for AdGuard VPN on Linux and macOS"
  homepage "https://github.com/AdguardTeam/AdGuardVPNCLI"
  license "proprietary"

  # Pinned to the latest release by scripts/update-versions.js, which runs on a
  # schedule (see .github/workflows/update-versions.yml). Do not edit the
  # managed block by hand — run `npm run update-versions` instead.
  #
  # NOTE: AdGuard VPN CLI is not an open-source project; binaries are
  # distributed through GitHub releases and the GitHub repo is used as an issue
  # tracker.
  # --- BEGIN MANAGED ---
  version "1.9.4"

  url "https://github.com/AdguardTeam/AdGuardVPNCLI/releases/download/v1.9.4/adguardvpn-cli-1.9.4-macos.tar.gz"
  sha256 "2c3f3faf7375b628d5d4aa9e2c04bdb2b590e4a8c6460b7c5bdd76b9262750d6"

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/AdguardTeam/AdGuardVPNCLI/releases/download/v1.9.4/adguardvpn-cli-1.9.4-linux-aarch64.tar.gz"
      sha256 "6dd775aa3579f75c0402699facdfec8f274f782f74f9ca51894efdd16af55796"
    else
      url "https://github.com/AdguardTeam/AdGuardVPNCLI/releases/download/v1.9.4/adguardvpn-cli-1.9.4-linux-x86_64.tar.gz"
      sha256 "8b10b063fb13104f5eb97abf8df872d47818db8febe2553c439e3da195446f1a"
    end
  end
  # --- END MANAGED ---

  def install
    bin.install "adguardvpn-cli"
    bash_completion.install "bash-completion.sh" => "adguardvpn-cli"
  end

  def caveats
    <<~EOS
      AdGuard VPN CLI is not an open-source project; the prebuilt binary is
      distributed through GitHub releases.
    EOS
  end

  test do
    assert_match(/AdGuard VPN CLI v\d+\.\d+\.\d+/, shell_output("#{bin}/adguardvpn-cli --version"))
  end
end
