# Pugi CLI 2 (@pugi/cli 2.x, npm `latest`). Pugi 2 is an npm package that runs
# on Node.js, so this formula installs the published package with Homebrew's
# node (the 1.x formula downloaded a native binary instead).
#
# Bump on every @pugi/cli release that moves npm `latest`: version in the url,
# and the sha256 of that tarball (`curl -sL <url> | shasum -a 256`).
# Pugi 1.x is not in this tap any more: `npm i -g @pugi/cli@legacy`.
class Pugi < Formula
  desc "AI product team in your terminal: describe a site or an app, Pugi builds it"
  homepage "https://pugi.io"
  url "https://registry.npmjs.org/@pugi/cli/-/cli-2.0.0-beta.9.tgz"
  version "2.0.0-beta.9"
  sha256 "5a1626d33f1e8733da409376d20da9829c5a2dda56f928008581e2ddfd8a5104"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    # Homebrew owns the install, so updates come from `brew upgrade pugi`:
    # Pugi's own background update (npm into this folder) is turned off.
    (bin/"pugi").write_env_script libexec/"bin/pugi",
      PATH:                 "#{formula_opt_bin("node")}:$PATH",
      PUGI_NO_UPDATE_CHECK: "1"
  end

  def caveats
    <<~EOS
      Update Pugi with: brew upgrade pugi
      Sign in: pugi login (your Pugi account, or your own ChatGPT plan on this computer)
      Pugi downloads its engine on the first run (about 90 MB, once).
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pugi --version")
  end
end
