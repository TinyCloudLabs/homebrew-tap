class Tinycloud < Formula
  desc "TinyCloud CLI: manage data, delegations and your local node"
  homepage "https://github.com/TinyCloudLabs/js-sdk"
  url "https://registry.npmjs.org/@tinycloud/cli/-/cli-1.16.0.tgz"
  sha256 "59ee37fcd6323a6b7ad6fcc851a7cbd93a3f9fe2eb13aadf2a1ad64335435aae"
  # The package is published under the EGPL, which has no SPDX identifier.
  license :cannot_represent

  depends_on "node"
  depends_on "tinycloudlabs/tap/tinycloud-node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec/"bin/tinycloud"
    # On Linux, `tc` would shadow iproute2's /usr/sbin/tc.
    bin.install_symlink libexec/"bin/tc" if OS.mac?

    return unless OS.mac?

    menubar_source = libexec/"lib/node_modules/@tinycloud/cli/assets/tray/macos-menubar.swift"
    swiftc = which("swiftc")
    return if swiftc.nil? || !menubar_source.exist?

    # Prebuild the menu bar helper; `tinycloud node tray` compiles it on first
    # use when it is absent, so a builder without swiftc still installs cleanly.
    quiet_system swiftc, "-O", menubar_source, "-o", libexec/"bin/tinycloud-node-menubar"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tinycloud --version")
    assert_match "Usage: tinycloud", shell_output("#{bin}/tinycloud --help")
  end
end
