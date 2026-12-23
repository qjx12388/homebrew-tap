class Ssv < Formula
  desc "Local-only sync health monitor, FastCDC snapshot CLI, and bulk Trash restorer"
  homepage "https://qjx12388.github.io/sync-safe-vault/"
  version "1.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on :linux

  on_intel do
    url "https://github.com/qjx12388/sync-safe-vault/releases/download/v#{version}/ssv-#{version}-linux-x86_64.tar.gz"
    sha256 "d15cd39561f5f43b80976832e151b0740852b88b444e3a4692aff9ffea92dedc"
  end

  def install
    bin.install "ssv", "ssvd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ssv --version")
  end
end
