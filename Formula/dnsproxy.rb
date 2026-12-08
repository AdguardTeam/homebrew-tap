class Dnsproxy < Formula
  desc "Simple DNS proxy with DoH, DoT, DoQ and DNSCrypt support"
  homepage "https://github.com/AdguardTeam/dnsproxy"
  license "Apache-2.0"

  # Pinned to the latest release by scripts/update-versions.js, which runs on a
  # schedule (see .github/workflows/update-versions.yml). Do not edit the
  # managed block by hand — run `npm run update-versions` instead.
  # --- BEGIN MANAGED ---
  version "0.87.1"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/AdguardTeam/dnsproxy/releases/download/v0.87.1/dnsproxy-darwin-arm64-v0.87.1.tar.gz"
      sha256 "f809f3facd1af317d4a7eaf01f4b40eb28b22695bec792273ec36cebbba520ce"
    else
      url "https://github.com/AdguardTeam/dnsproxy/releases/download/v0.87.1/dnsproxy-darwin-amd64-v0.87.1.tar.gz"
      sha256 "c84fa529996dc0da297790249cf82e720ad96983370b19c92804b4c749834b8c"
    end
  elsif Hardware::CPU.arm?
    url "https://github.com/AdguardTeam/dnsproxy/releases/download/v0.87.1/dnsproxy-linux-arm64-v0.87.1.tar.gz"
    sha256 "d4243c1095fc9149037de910c6a2a6a528ae87351d392298d8d96e34c6f5e0ac"
  else
    url "https://github.com/AdguardTeam/dnsproxy/releases/download/v0.87.1/dnsproxy-linux-amd64-v0.87.1.tar.gz"
    sha256 "44dbf6dd02085f669829072abb8af9c4bcc6a3db4f079e4c102a4b3439b6a1bc"
  end
  # --- END MANAGED ---

  def install
    # Each archive contains a single top-level directory (the platform name);
    # Homebrew cds into it, so the binary is at the top level here.
    bin.install "dnsproxy"
  end

  test do
    assert_match(/dnsproxy version v\d+\.\d+\.\d+/, shell_output("#{bin}/dnsproxy --version"))
  end
end
