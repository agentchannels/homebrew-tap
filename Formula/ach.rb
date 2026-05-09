class Ach < Formula
  desc "Connect Claude Managed Agents to messaging channels like Slack"
  homepage "https://github.com/agentchannels/agentchannels"
  url "https://registry.npmjs.org/agentchannels/-/agentchannels-0.2.0.tgz"
  sha256 "c5455d0c774bca55d2f6caa07355b1b94da3ba241c9f7ab92feac7a5881cbed9"
  license "Apache-2.0"

  depends_on "node@22"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec/"bin/ach"
  end

  test do
    assert_match "agentchannels", shell_output("#{bin}/ach --help")
  end
end
