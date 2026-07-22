# typed: false
# frozen_string_literal: true

# Homebrew formula for bb — the Bitbucket CLI.
# Installs the prebuilt release binary for the user's platform.
class Bb < Formula
  desc "Bitbucket CLI — manage PRs, pipelines, repos, and more from the terminal"
  homepage "https://github.com/MarcosT96/bb-cli"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/MarcosT96/bb-cli/releases/download/v#{version}/bb-aarch64-apple-darwin"
      sha256 "ea265008e7deb358c0ef8e151f28b161038e84060eaddf06b7f4849e2acbfdce"
    end
    on_intel do
      url "https://github.com/MarcosT96/bb-cli/releases/download/v#{version}/bb-x86_64-apple-darwin"
      sha256 "0ece8b85a84fa3f37f0bba5bca2b2866b8d1d9e3ef55863fa0f7258dde2998b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MarcosT96/bb-cli/releases/download/v#{version}/bb-aarch64-unknown-linux-gnu"
      sha256 "1bd1dc72b0217a651df35220a931fbc71579e77dfb5d431e4b4d9ea4c61d66ee"
    end
    on_intel do
      url "https://github.com/MarcosT96/bb-cli/releases/download/v#{version}/bb-x86_64-unknown-linux-gnu"
      sha256 "746f125d920b4c85e853a3b6f252eba90f95c1746d802af44b9cac212d7a02e5"
    end
  end

  def install
    # The downloaded asset is the bare binary named per-target; install it as `bb`.
    bin.install Dir["*"].first => "bb"
  end

  test do
    assert_match "bb #{version}", shell_output("#{bin}/bb --version")
  end
end
