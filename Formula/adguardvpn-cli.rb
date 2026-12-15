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
  version "1.9.3"

  url "https://github.com/AdguardTeam/AdGuardVPNCLI/releases/download/v1.9.3/adguardvpn-cli-1.9.3-macos.tar.gz"
  sha256 "d8ada275b1ec1bd51c8fc302030330f7313612aa83675fd0018e5eb22a0eec36"

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/AdguardTeam/AdGuardVPNCLI/releases/download/v1.9.3/adguardvpn-cli-1.9.3-linux-aarch64.tar.gz"
      sha256 "98672fbe6c6f419063eeedd0a78a5c4c8ae661c485d3614f3f4b78848f8a3300"
    else
      url "https://github.com/AdguardTeam/AdGuardVPNCLI/releases/download/v1.9.3/adguardvpn-cli-1.9.3-linux-x86_64.tar.gz"
      sha256 "4ef1033eba2dfbfdafd80e6835048aac867a475ad01d11094dd6aefc032d1320"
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
