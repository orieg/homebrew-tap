# typed: false
# frozen_string_literal: true

class Discipline < Formula
  desc "Universal CI/CD gatekeeper and AI coding agent diff sentinel"
  homepage "https://github.com/orieg/discipline"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/orieg/discipline/releases/download/v0.31.0/discipline-aarch64-apple-darwin.tar.gz"
      sha256 "e1300cb06841a65e7e3689c35190268a5a2989587509bbd5199204a4d8e5866f"
    else
      url "https://github.com/orieg/discipline/releases/download/v0.31.0/discipline-x86_64-apple-darwin.tar.gz"
      sha256 "c56f058581fe1311be22a80207cc54b807ae530af3bff6abeef95e64da37321b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/orieg/discipline/releases/download/v0.31.0/discipline-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e9233df6f0d165507acb668d821342b741667e24491eab5722ed7f66e6efaa54"
    else
      url "https://github.com/orieg/discipline/releases/download/v0.31.0/discipline-x86_64-unknown-linux-musl.tar.gz"
      sha256 "83dbf508781ad9ddf8cf45bf5a662b343a672dc18370ea6bf3e4edef8bdf8cf3"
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
