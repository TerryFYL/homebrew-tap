cask "claude-pet" do
  version "0.1.1"
  sha256 "4804c2f17b9b1af4f004b3043930d302bc8f467c1a537ee02c462087efddf0af"

  url "https://github.com/TerryFYL/claude-pet/releases/download/v0.1.1/ClaudePet-0.1.1-macos-universal.zip"
  name "Claude Pet"
  desc "Local desktop companion for Claude sessions"
  homepage "https://github.com/TerryFYL/claude-pet"

  depends_on macos: ">= :ventura"
  depends_on formula: "python@3.14"

  app "ClaudePet.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "/Applications/ClaudePet.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Preferences/com.terry.claude-pet.plist",
  ]
end
