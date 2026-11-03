# typed: false
# frozen_string_literal: true

class Discipline < Formula
  desc "Universal CI/CD gatekeeper and AI coding agent diff sentinel"
  homepage "https://github.com/orieg/discipline"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/orieg/discipline/releases/download/v0.30.0/discipline-aarch64-apple-darwin.tar.gz"
      sha256 "01e916d0f7f789b8dc2b58d9d3a3db03b4e6ff51b6365cdd4bb212017e79e394"
    else
      url "https://github.com/orieg/discipline/releases/download/v0.30.0/discipline-x86_64-apple-darwin.tar.gz"
      sha256 "8892001cf9eea77e092c250d257099fb80ba0e0898e3f0e904cbf414b7f99de4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/orieg/discipline/releases/download/v0.30.0/discipline-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9235859a6c982ef9d6dc201d71c907943088206571dd3009b5276d1faff8ee65"
    else
      url "https://github.com/orieg/discipline/releases/download/v0.30.0/discipline-x86_64-unknown-linux-musl.tar.gz"
      sha256 "60fd6c7332df56ee9eb8a4dcad8daf5d9eb30845432dd3639fe752c16fb5e74f"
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
