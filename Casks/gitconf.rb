cask "gitconf" do
  version "0.0.1"
  sha256 "162058a29aaad069137256265eb73a854f6f68d430ee4fddb1ea11c537c89bfb"

  url "https://github.com/tamarous/gitconf/releases/download/v0.0.1/GitConf.zip"
  name "GitConf"
  desc "Simple macOS app to manage global Git settings"
  homepage "https://github.com/tamarous/gitconf"

  app "GitConf.app"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  zap trash: [
    "~/Library/Preferences/com.trae.GitConf.plist",
    "~/Library/Application Support/GitConf",
  ]
end
