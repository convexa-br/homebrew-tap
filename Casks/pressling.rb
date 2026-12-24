cask "pressling" do
  version "27.0.2"
  sha256 "00e764913c0d034537d9bece9a39549f5649c5afb926fb382932decb85ca7b09"

  url "https://downloads.convexa.com.br/pressling/Pressling-#{version}.dmg"
  name "Pressling"
  desc "Make PNG, JPEG, GIF and SVG images smaller"
  homepage "https://convexa.com.br/pressling/"

  livecheck do
    url "https://downloads.convexa.com.br/pressling/atualizacoes/estavel.json"
    strategy :json do |json|
      json["version"]&.split("+")&.first
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "Pressling.app"

  zap trash: [
    "~/Library/Application Support/br.com.convexa.pressling",
    "~/Library/Caches/br.com.convexa.pressling",
    "~/Library/HTTPStorages/br.com.convexa.pressling",
    "~/Library/Preferences/br.com.convexa.pressling.plist",
    "~/Library/Saved Application State/br.com.convexa.pressling.savedState",
    "~/Library/WebKit/br.com.convexa.pressling",
  ]
end
