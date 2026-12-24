# typed: strict
# frozen_string_literal: true

# Rendered by sovnedge/harness-hub's publish-harness-cli workflow from
# packaging/homebrew/harness.rb.tmpl for the harness-v0.1.4 tag. Do not edit
# by hand: the next release replaces this file.

# Installs the Harness Hub command line from the Service Operations Nexus.
class Harness < Formula
  desc "List, run and inspect Harness Hub harnesses"
  homepage "https://github.com/sovnedge/harness-hub"
  version "0.1.4"
  license :cannot_represent

  # artifacts.ops.sovn.net is internal-only (internal network or VPN) and
  # serves these archives without credentials.
  on_macos do
    if Hardware::CPU.arm?
      url "https://artifacts.ops.sovn.net/repository/harness-hub/" \
          "cli/0.1.4/harness-0.1.4-darwin-arm64.tar.gz"
      sha256 "6d95c7037a3fa09cfe3640a262eb49bd2557eb569e53b81261bd06a054bf1135"
    else
      url "https://artifacts.ops.sovn.net/repository/harness-hub/" \
          "cli/0.1.4/harness-0.1.4-darwin-amd64.tar.gz"
      sha256 "53be0a25c5007a10edbe0d8dd2f7311bc7df7c8e63ec6eb31b2eddcde7b5daf9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://artifacts.ops.sovn.net/repository/harness-hub/" \
          "cli/0.1.4/harness-0.1.4-linux-arm64.tar.gz"
      sha256 "a4c8554c97a9196118e6b5bb958a6569de1fa97c16a5a65e398fbc229687a12d"
    else
      url "https://artifacts.ops.sovn.net/repository/harness-hub/" \
          "cli/0.1.4/harness-0.1.4-linux-amd64.tar.gz"
      sha256 "c3ea86c24032833da848dd3ea4cb63e7006e726b34353dbaeef2e812ef48b1df"
    end
  end

  def install
    bin.install "harness"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/harness version").strip
  end
end
