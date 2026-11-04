# typed: false
# frozen_string_literal: true

class Discipline < Formula
  desc "Universal CI/CD gatekeeper and AI coding agent diff sentinel"
  homepage "https://github.com/orieg/discipline"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/orieg/discipline/releases/download/v0.30.1/discipline-aarch64-apple-darwin.tar.gz"
      sha256 "7b4a60ebf7c4e21ef6c59369ef54d2fa463a7df0ced7515c7b326529fe4b746a"
    else
      url "https://github.com/orieg/discipline/releases/download/v0.30.1/discipline-x86_64-apple-darwin.tar.gz"
      sha256 "57cce53b4f67897410a3ad9091697e7fa3805e72f2a0bc254089cb445f56d20f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/orieg/discipline/releases/download/v0.30.1/discipline-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6718b551ee2ac31c1192ee4f431b26e779d9c131eff42e154d76884d53021157"
    else
      url "https://github.com/orieg/discipline/releases/download/v0.30.1/discipline-x86_64-unknown-linux-musl.tar.gz"
      sha256 "461b007dab779617a1fc5a55e60bcfd607a479d5d9b14775f4f04ef73bccaf1c"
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
