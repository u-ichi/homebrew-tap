cask "recadio" do
  version "2.1"
  sha256 "90386e77e77fe5a5b85a91e8501d6c377f64da87a524249cffea4417a3a55be1"

  url "https://recadio.com/releases/Recadio%20#{version}.dmg"
  name "Recadio"
  desc "Radio recorder"
  homepage "https://recadio.com/"

  livecheck do
    url "https://recadio.com/releases/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :ventura

  app "Recadio.app"

  zap trash: "~/Library/Containers/com.dgrcode.recadio"
end
