# typed: false
# frozen_string_literal: true

class Discipline < Formula
  desc "Universal CI/CD gatekeeper and AI coding agent diff sentinel"
  homepage "https://github.com/orieg/discipline"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/orieg/discipline/releases/download/v0.33.1/discipline-aarch64-apple-darwin.tar.gz"
      sha256 "6e747dbdd0169c3fac1ade20e6f437bbf0160aa00ce5853be5d4963bb321d53e"
    else
      url "https://github.com/orieg/discipline/releases/download/v0.33.1/discipline-x86_64-apple-darwin.tar.gz"
      sha256 "a3edf83a0dc16feac8ce553c53fa367e62398bed8872d88b80844134dfffda84"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/orieg/discipline/releases/download/v0.33.1/discipline-aarch64-unknown-linux-musl.tar.gz"
      sha256 "46cd199dc24a271f64a44a92fd99cc8a41dc7c3d8db5ba90032724944637d79e"
    else
      url "https://github.com/orieg/discipline/releases/download/v0.33.1/discipline-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c05cf1b5f5bc2f16b100162003db9152dd9dc2b4226a35b8e70ba04205d8e088"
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
