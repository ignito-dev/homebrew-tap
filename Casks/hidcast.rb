cask "hidcast" do
  version "0.3.13"

  on_arm do
    sha256 "861aedc5e1d5f0f445b9956b731a8f347e1d8c227d88d0e755395a316f1e6a8e"

    url "https://github.com/ignito-dev/hidcast/releases/download/v#{version}/HIDCast-#{version}-macos-arm64.dmg"
  end
  on_intel do
    sha256 "f092ac5c365e9580002fd5fe4f7e4e4629b4ce2ede4452d9a70d39fee5b56081"

    url "https://github.com/ignito-dev/hidcast/releases/download/v#{version}/HIDCast-#{version}-macos-x86_64.dmg"
  end

  name "HIDCast"
  desc "Use your keyboard and mouse on another computer through a USB dongle"
  homepage "https://github.com/ignito-dev/hidcast"

  depends_on macos: ">= :monterey"

  app "HIDCast.app"
  binary "#{appdir}/HIDCast.app/Contents/MacOS/hidcast"

  zap trash: "~/Library/Application Support/hidcast"
end
