class AdguardCli < Formula
  desc "Command-line interface for AdGuard (ad-blocking) on Linux and macOS"
  homepage "https://github.com/AdguardTeam/AdGuardCLI"
  license "proprietary"

  # Pinned to the latest release by scripts/update-versions.js, which runs on a
  # schedule (see .github/workflows/update-versions.yml). Do not edit the
  # managed block by hand — run `npm run update-versions` instead.
  #
  # NOTE: AdGuard CLI is not an open-source project; binaries are distributed
  # through GitHub releases and the GitHub repo is used as an issue tracker.
  # --- BEGIN MANAGED ---
  version "1.5.2"

  url "https://github.com/AdguardTeam/AdGuardCLI/releases/download/v1.5.2/adguard-cli-1.5.2-macos.tar.gz"
  sha256 "d42cb2e9ba493a8d9b92ea5327227c3c80259a4abbba3a9406f5dddf929294fa"

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/AdguardTeam/AdGuardCLI/releases/download/v1.5.2/adguard-cli-1.5.2-linux-aarch64.tar.gz"
      sha256 "3af9f1ef8b3004044f4b537815a4b8785e804011217f2ec17d06580fc50103c6"
    else
      url "https://github.com/AdguardTeam/AdGuardCLI/releases/download/v1.5.2/adguard-cli-1.5.2-linux-x86_64.tar.gz"
      sha256 "2367143a2edb07be5e583869404a6fea790993ac743b62463d1a917d08932592"
    end
  end
  # --- END MANAGED ---

  def install
    bin.install "adguard-cli"
    bash_completion.install "bash-completion.sh" => "adguard-cli"
  end

  def caveats
    <<~EOS
      For system-wide DNS filtering on macOS you may need to run
        sudo adguard-cli configure
      AdGuard CLI is not an open-source project; the prebuilt binary is
      distributed through GitHub releases.
    EOS
  end

  test do
    assert_match(/AdGuard CLI v\d+\.\d+\.\d+/, shell_output("#{bin}/adguard-cli --version"))
  end
end
