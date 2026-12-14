class Lingerless < Formula
  desc "List and quit the Mac apps Force Quit can't see"
  homepage "https://github.com/Sanchit-hub/lingerless"
  url "https://github.com/Sanchit-hub/lingerless/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "089d72cc4fab65a7245b6e1d23e45729aa854ffaf83d3c4c77a429f69d542cb1"
  license "MIT"

  depends_on xcode: ["16.0", :build]
  depends_on macos: :sonoma

  def install
    # Built on your Mac from source, so macOS never quarantines it and shows no "malware" warning.
    with_env(ARCH: "native", NO_ZIP: "1", SWIFT_BUILD_FLAGS: "--disable-sandbox") do
      system "./Scripts/make-app.sh"
    end
    prefix.install "build/Lingerless.app"
    bin.install_symlink prefix/"Lingerless.app/Contents/Resources/lingerless"
  end

  def caveats
    <<~EOS
      Open the menu-bar app:
        open #{opt_prefix}/Lingerless.app

      To find it in Launchpad and Spotlight, link it into your Applications folder:
        mkdir -p ~/Applications && ln -sf #{opt_prefix}/Lingerless.app ~/Applications/Lingerless.app

      The `lingerless` command is already on your PATH. Try: lingerless list
      After `brew upgrade lingerless`, turn "Open at login" off and on again in the ⚙︎ menu.
    EOS
  end

  test do
    assert_match "lingerless: list and quit", shell_output("#{bin}/lingerless --help")
    assert_match "Keep list", shell_output("#{bin}/lingerless keep list")
  end
end
