class Ach < Formula
  desc "Connect Claude Managed Agents to messaging channels like Slack"
  homepage "https://github.com/agentchannels/agentchannels"
  url "https://registry.npmjs.org/agentchannels/-/agentchannels-0.1.3.tgz"
  sha256 "f2d7caf87b4394b9659d901ce3ce13e593a4aa69d869a89af180abf398ee6da7"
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
