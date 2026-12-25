# typed: false
# frozen_string_literal: true

class Discipline < Formula
  desc "Universal CI/CD gatekeeper and AI coding agent diff sentinel"
  homepage "https://github.com/orieg/discipline"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/orieg/discipline/releases/download/v0.34.0/discipline-aarch64-apple-darwin.tar.gz"
      sha256 "3540623ea853823bdeac80b4e0afa3d7173059ebd13e193dc884befddc594942"
    else
      url "https://github.com/orieg/discipline/releases/download/v0.34.0/discipline-x86_64-apple-darwin.tar.gz"
      sha256 "d42242d3296de88f96db1c3c6af5df7693a060bb31f1adb6e84bc415bb13695f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/orieg/discipline/releases/download/v0.34.0/discipline-aarch64-unknown-linux-musl.tar.gz"
      sha256 "424ee9006b00c0fda1c821e5888ac090413e6dd23550e5ead33d27558b52173e"
    else
      url "https://github.com/orieg/discipline/releases/download/v0.34.0/discipline-x86_64-unknown-linux-musl.tar.gz"
      sha256 "20500b78247712b8ed906aa424000947d4a86821379d2a034b119c75b820e57f"
    end
  end

  def install
    bin.install "discipline"
    man1.install "man/man1/discipline.1" if File.exist?("man/man1/discipline.1")
    man5.install "man/man5/discipline.toml.5" if File.exist?("man/man5/discipline.toml.5")
    generate_completions_from_executable(bin/"discipline", "completions")
  end

  test do
    assert_match "discipline #{version}", shell_output("#{bin}/discipline --version")
  end
end
