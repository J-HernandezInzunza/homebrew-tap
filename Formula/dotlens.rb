# Written by dotlens's release workflow from packaging/homebrew/dotlens.rb.in; edit it there.
class Dotlens < Formula
  desc "Sync your dotfiles across machines, and see every change first"
  homepage "https://github.com/J-HernandezInzunza/dotlens"
  license "MIT"

  # dotlens runs git for every change it records.
  uses_from_macos "git"

  on_macos do
    on_arm do
      url "https://github.com/J-HernandezInzunza/dotlens/releases/download/v0.2.0/dotlens-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "2785a92a071cae098b96c72cc0301320ba99c46ad7a74799782a901739dbe783" # aarch64-apple-darwin
    end
    on_intel do
      url "https://github.com/J-HernandezInzunza/dotlens/releases/download/v0.2.0/dotlens-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "e02cb143c1ea34713cef22cecdb40536e762f36002e54a3ea4de9e4e974e45ed" # x86_64-apple-darwin
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/J-HernandezInzunza/dotlens/releases/download/v0.2.0/dotlens-0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3e2df9dcc823ea4b375acb2ec2630fb6b530020758f26175bee245b05d297a0b" # aarch64-unknown-linux-gnu
    end
    on_intel do
      url "https://github.com/J-HernandezInzunza/dotlens/releases/download/v0.2.0/dotlens-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f9874d4492a0bb89f87b09514c544f98b376f88c8c4087045b6ea3177b8e87aa" # x86_64-unknown-linux-gnu
    end
  end

  def install
    bin.install "dotlens"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotlens --version")
  end
end
