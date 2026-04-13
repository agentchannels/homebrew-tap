class Ach < Formula
  desc "Connect Claude Managed Agents to messaging channels like Slack"
  homepage "https://github.com/agentchannels/agentchannels"
  url "https://registry.npmjs.org/agentchannels/-/agentchannels-0.1.4.tgz"
  sha256 "f708f09d38dea6e92e93c717edfc81503e447880fc54b48e60221c9bf47ad651"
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
