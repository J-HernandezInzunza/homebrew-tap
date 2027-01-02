# Written by dotlens's release workflow from packaging/homebrew/dotlens.rb.in; edit it there.
class Dotlens < Formula
  desc "Sync your dotfiles across machines, and see every change first"
  homepage "https://github.com/J-HernandezInzunza/dotlens"
  license "MIT"

  # dotlens runs git for every change it records.
  uses_from_macos "git"

  on_macos do
    on_arm do
      url "https://github.com/J-HernandezInzunza/dotlens/releases/download/v0.3.0/dotlens-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "045a978c08f36b5fdb28e7fb6fea10d751c7d3f1c9d6efff71a90fcf3ab82531" # aarch64-apple-darwin
    end
    on_intel do
      url "https://github.com/J-HernandezInzunza/dotlens/releases/download/v0.3.0/dotlens-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "ca1721fb3949b47468ac20f850da17f5a3e6e3a8ab3e4768fbc3fe62eaf321ce" # x86_64-apple-darwin
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/J-HernandezInzunza/dotlens/releases/download/v0.3.0/dotlens-0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5e37d7acfa93265f486286aacff8c490dc5386321a827a8cde3dc34d1e804cf5" # aarch64-unknown-linux-gnu
    end
    on_intel do
      url "https://github.com/J-HernandezInzunza/dotlens/releases/download/v0.3.0/dotlens-0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f1cdcf7a13b1ab07d7a08572dee7ea4d07e492ddafdc87324009866a3d808a2c" # x86_64-unknown-linux-gnu
    end
  end

  def install
    bin.install "dotlens"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotlens --version")
  end
end
