# typed: false
# frozen_string_literal: true

# Homebrew formula for jenkins-cli — a Jenkins CLI + MCP server.
# Installs the prebuilt release binary for the user's platform.
class JenkinsCli < Formula
  desc "Jenkins CLI + MCP server — trigger builds, check status, tail logs from the terminal"
  homepage "https://github.com/MarcosT96/jenkins-cli"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/MarcosT96/jenkins-cli/releases/download/v#{version}/jenkins-aarch64-apple-darwin"
      sha256 "fd01ee27e2742305b6938f55d74e78c6d171fb85bd175f4c30e24e5ebd8a77d0"
    end
    on_intel do
      url "https://github.com/MarcosT96/jenkins-cli/releases/download/v#{version}/jenkins-x86_64-apple-darwin"
      sha256 "605d97fb093e7bb8eb1971a90c73200e74d34e4e1f339b9a9432aa4b3bc6e19c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MarcosT96/jenkins-cli/releases/download/v#{version}/jenkins-aarch64-unknown-linux-gnu"
      sha256 "4652276962efe50a99be8397a94b258c27e8a571e52e55b6aec0b689606b0192"
    end
    on_intel do
      url "https://github.com/MarcosT96/jenkins-cli/releases/download/v#{version}/jenkins-x86_64-unknown-linux-gnu"
      sha256 "d3f390075ca2f8cae3dc84fb2569bef1681e84465dfa3126efce64541da39552"
    end
  end

  def install
    # The downloaded asset is the bare binary named per-target; install it as `jenkins`.
    bin.install Dir["*"].first => "jenkins"
  end

  test do
    assert_match "jenkins #{version}", shell_output("#{bin}/jenkins --version")
  end
end
