class Ach < Formula
  desc "Connect Claude Managed Agents to messaging channels like Slack"
  homepage "https://github.com/agentchannels/agentchannels"
  url "https://registry.npmjs.org/agentchannels/-/agentchannels-0.1.2.tgz"
  sha256 "ffee45bc0fd311b4cc5266d1cec0da3903b4ef6c6b0d086e0e4f305bdf2d1f2e"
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
