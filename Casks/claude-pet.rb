cask "claude-pet" do
  version "0.1.0"
  sha256 "34daf994e503f7b657700310d0491bebed52aa3bcc1d6b662a5ecbf729de82bf"

  url "https://github.com/TerryFYL/claude-pet/releases/download/v0.1.0/ClaudePet-0.1.0-macos-universal.zip"
  name "Claude Pet"
  desc "Local desktop companion for Claude sessions"
  homepage "https://github.com/TerryFYL/claude-pet"

  depends_on macos: ">= :ventura"
  depends_on formula: "python@3.14"

  app "ClaudePet.app"

  zap trash: [
    "~/Library/Preferences/com.terry.claude-pet.plist",
  ]
end
