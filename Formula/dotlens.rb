# Written by dotlens's release workflow from packaging/homebrew/dotlens.rb.in; edit it there.
class Dotlens < Formula
  desc "Sync your dotfiles across machines, and see every change first"
  homepage "https://github.com/J-HernandezInzunza/dotlens"
  version "0.1.0"
  license "MIT"

  # dotlens runs git for every change it records.
  uses_from_macos "git"

  on_macos do
    on_arm do
      url "https://github.com/J-HernandezInzunza/dotlens/releases/download/v#{version}/dotlens-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "d8237aec0016acf8e77e600cd243afa35235e2af127167f444bd5f1d00a293ba" # aarch64-apple-darwin
    end
    on_intel do
      url "https://github.com/J-HernandezInzunza/dotlens/releases/download/v#{version}/dotlens-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "020aa5b9d9def8ee28c093c12d1d8267966ba0b5a650b2101d5b592cfb664e96" # x86_64-apple-darwin
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/J-HernandezInzunza/dotlens/releases/download/v#{version}/dotlens-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d4c6557550aea31e8f8c01b116a097c7ff9b717e0d76a18411c7d6b5ba974b7b" # aarch64-unknown-linux-gnu
    end
    on_intel do
      url "https://github.com/J-HernandezInzunza/dotlens/releases/download/v#{version}/dotlens-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d700cdf0918f7947f6f554385a757440f36ea9e5ccc3a0f585a45db9085e2fef" # x86_64-unknown-linux-gnu
    end
  end

  def install
    bin.install "dotlens"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotlens --version")
  end
end
