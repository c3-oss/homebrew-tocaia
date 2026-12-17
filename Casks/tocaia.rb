cask "tocaia" do
  version "0.5.0"
  sha256 "bfdf9cf882e1660c47d3763b25ff19e565f4096bfebf11b064ecd40113d30369"

  url "https://github.com/c3-oss/tocaia/releases/download/v#{version}/Tocaia-macOS-arm64.dmg"
  name "Tocaia"
  desc "Meeting assistant for live transcription, suggestions and summaries"
  homepage "https://github.com/c3-oss/tocaia"

  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "Tocaia.app"

  uninstall quit: "app.tocaia.Tocaia"
end
