# typed: false
# frozen_string_literal: true

# Driftlog CLI Homebrew formula.
#
# Canonical copy lives in the tap repo herocodess/homebrew-driftlog at
# Formula/driftlog.rb. This file is the source-of-truth seed kept in the
# monorepo for review; the `homebrew-bump` workflow re-derives `url` +
# `sha256` from the npm registry and pushes the update to the tap on each
# release. Users install via:
#
#   brew tap herocodess/driftlog && brew install driftlog
class Driftlog < Formula
  desc "Local-first architectural drift detection"
  homepage "https://driftlog.dev"
  url "https://registry.npmjs.org/driftlog/-/driftlog-1.0.1.tgz"
  sha256 "00c434d5a665439da77742dd89ac20f79596e39308d79b32edaf396f2ca67dcc"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/driftlog --version")
  end
end
