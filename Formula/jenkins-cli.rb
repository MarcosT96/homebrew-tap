# typed: false
# frozen_string_literal: true

# Homebrew formula for jenkins-cli — a Jenkins CLI + MCP server.
# Installs the prebuilt release binary for the user's platform.
class JenkinsCli < Formula
  desc "Jenkins CLI + MCP server — trigger builds, check status, tail logs from the terminal"
  homepage "https://github.com/MarcosT96/jenkins-cli"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/MarcosT96/jenkins-cli/releases/download/v#{version}/jenkins-aarch64-apple-darwin"
      sha256 "83e2adb8532990cfcf66c5fc5646d437a90b4930483980a66755cd83cce81b2f"
    end
    on_intel do
      url "https://github.com/MarcosT96/jenkins-cli/releases/download/v#{version}/jenkins-x86_64-apple-darwin"
      sha256 "97e3c6e50cfa0a03f6786296a2d36a1213c59976e6adf7bdf8e51ec2c563495b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MarcosT96/jenkins-cli/releases/download/v#{version}/jenkins-aarch64-unknown-linux-gnu"
      sha256 "a8efbf6c687deb80b9f6e4e71be635040e8a62c7fffd216dccc3c6e6537a74a2"
    end
    on_intel do
      url "https://github.com/MarcosT96/jenkins-cli/releases/download/v#{version}/jenkins-x86_64-unknown-linux-gnu"
      sha256 "e1d3bc8d09e4babb744fc9171ce6ddb5b80d616b1fed1e9b550b1beec5242579"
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
