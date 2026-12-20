# Homebrew Cask for ModelDive (Universal macOS: Apple Silicon & Intel).
# Auto-stamped with release version and SHA-256 during GitHub Release publishing.
#
# Install directly from a release asset or tap:
#   brew install --cask ./modeldive.rb

cask "modeldive" do
  version "0.3.10"
  sha256 "f4f19253d046e71a89ae8c287ddf8fa37be1fbe0de8963e4f11b4837c8ac1fdb"

  url "https://github.com/AbdullahAfifyKhalil/ModelDive/releases/download/v0.3.10/ModelDive-0.3.10-macos-universal.dmg"
  name "ModelDive"
  desc "Zero-dependency native AI model inspector, interpretability lab, and local runtime"
  homepage "https://github.com/AbdullahAfifyKhalil/ModelDive"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "ModelDive.app"
  binary "#{appdir}/ModelDive.app/Contents/MacOS/modeldive"

  zap trash: [
    "~/Library/Application Support/ModelDive",
    "~/Library/Preferences/com.afify.modeldive.plist",
    "~/Library/Saved Application State/com.afify.modeldive.savedState",
  ]
end
