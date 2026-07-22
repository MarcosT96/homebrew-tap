# typed: false
# frozen_string_literal: true

# Homebrew formula for bb — the Bitbucket CLI.
# Installs the prebuilt release binary for the user's platform.
class Bb < Formula
  desc "Bitbucket CLI — manage PRs, pipelines, repos, and more from the terminal"
  homepage "https://github.com/MarcosT96/bb-cli"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/MarcosT96/bb-cli/releases/download/v#{version}/bb-aarch64-apple-darwin"
      sha256 "55a5f757a1a68800bc12e269cab898d791beea04000c2b4cd5a8a7432b28b70e"
    end
    on_intel do
      url "https://github.com/MarcosT96/bb-cli/releases/download/v#{version}/bb-x86_64-apple-darwin"
      sha256 "2c9ba0faeebca1ea1770532542a3ab861d08d18e39ab808d22dcfd6fa845e772"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MarcosT96/bb-cli/releases/download/v#{version}/bb-aarch64-unknown-linux-gnu"
      sha256 "44afcae7da819c88f2093cc940773a7a49e22b54f510e0a6daafd1582f83f5e4"
    end
    on_intel do
      url "https://github.com/MarcosT96/bb-cli/releases/download/v#{version}/bb-x86_64-unknown-linux-gnu"
      sha256 "636ad2093254711e915ff2e3d66084f2e8e36c54ebc8fe7aa699ab60fad9191b"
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
