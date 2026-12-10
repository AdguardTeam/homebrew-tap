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
  version "1.5.3"

  url "https://github.com/AdguardTeam/AdGuardCLI/releases/download/v1.5.3/adguard-cli-1.5.3-macos.tar.gz"
  sha256 "c38cda61154f85602dd8eee18937762a8ea197b1d2d5487bdb2c6dd4b77c62b3"

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/AdguardTeam/AdGuardCLI/releases/download/v1.5.3/adguard-cli-1.5.3-linux-aarch64.tar.gz"
      sha256 "d48b64a9180f10224299b6e71343b03c462474c42449e8a38a8fc346d7051f99"
    else
      url "https://github.com/AdguardTeam/AdGuardCLI/releases/download/v1.5.3/adguard-cli-1.5.3-linux-x86_64.tar.gz"
      sha256 "b04c261a8098197afa035616048003e1e071d397b262cb21ce4af0b4f5454a52"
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
