# typed: false
# frozen_string_literal: true

class Discipline < Formula
  desc "Universal CI/CD gatekeeper and AI coding agent diff sentinel"
  homepage "https://github.com/orieg/discipline"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/orieg/discipline/releases/download/v0.29.0/discipline-aarch64-apple-darwin.tar.gz"
      sha256 "66fa51b23ef0531ea68dd68c3cc242480f0fb0a739443b7ece15fd4cdc4eeecd"
    else
      url "https://github.com/orieg/discipline/releases/download/v0.29.0/discipline-x86_64-apple-darwin.tar.gz"
      sha256 "0dae2892c8fe202967826a50951aa002a563eca6dafb3b56248e25f40e7ec5fd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/orieg/discipline/releases/download/v0.29.0/discipline-aarch64-unknown-linux-musl.tar.gz"
      sha256 "52e0168078194ee5170b5ac38ae69bf589dd90042447682dd2b5dcef77573d22"
    else
      url "https://github.com/orieg/discipline/releases/download/v0.29.0/discipline-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ec84e62c4d898d5a6e1b31c723d6f8acc3d39f7702c7939d9794b11bd501cea9"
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
