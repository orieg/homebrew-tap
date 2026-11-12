# typed: false
# frozen_string_literal: true

class Discipline < Formula
  desc "Universal CI/CD gatekeeper and AI coding agent diff sentinel"
  homepage "https://github.com/orieg/discipline"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/orieg/discipline/releases/download/v0.32.0/discipline-aarch64-apple-darwin.tar.gz"
      sha256 "888a6f62ffe143e2ee9cf484ae69081841b523f82e793a04ab4bd83575977568"
    else
      url "https://github.com/orieg/discipline/releases/download/v0.32.0/discipline-x86_64-apple-darwin.tar.gz"
      sha256 "237ddd8821c3df4de98fde8ac61aaa00a2c2aad01442b8fca0aa4710e902f5b8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/orieg/discipline/releases/download/v0.32.0/discipline-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7ead32bb1a7a4adec35702d6b4db96763e8d2a4a6e00e36853a004a23ad42f7b"
    else
      url "https://github.com/orieg/discipline/releases/download/v0.32.0/discipline-x86_64-unknown-linux-musl.tar.gz"
      sha256 "da0cf67af5a053e51746d705860c89164bbd3ccff42961b426297f778ae589ac"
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
