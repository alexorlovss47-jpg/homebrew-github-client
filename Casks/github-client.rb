cask "github-client" do
  version "0.1.0"
  sha256 "1b2506567d878281d5eb3f51d29a200cfe24a03abdb29200e4687181155fa47a"

  url "https://github.com/alexorlovss47-jpg/github-client/releases/download/v#{version}/github-client_#{version}_aarch64.dmg"
  name "GitHub-клиент"
  desc "Native GitHub client for macOS — repos, pull requests and issues without a browser"
  homepage "https://github.com/alexorlovss47-jpg/github-client"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :big_sur

  app "github-client.app"

  zap trash: [
    "~/Library/Application Support/com.alexorlovsmailru.github-client",
    "~/Library/Caches/com.alexorlovsmailru.github-client",
    "~/Library/Preferences/com.alexorlovsmailru.github-client.plist",
    "~/Library/Saved Application State/com.alexorlovsmailru.github-client.savedState",
    "~/Library/Logs/com.alexorlovsmailru.github-client",
  ]
end
