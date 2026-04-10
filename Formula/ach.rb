class Ach < Formula
  desc "Connect Claude Managed Agents to messaging channels like Slack"
  homepage "https://github.com/agentchannels/agentchannels"
  url "https://registry.npmjs.org/agentchannels/-/agentchannels-0.1.0.tgz"
  sha256 "fceb3de413e5adf62e9932e9025fe5579823075980560983a7163b87b5618045"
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
