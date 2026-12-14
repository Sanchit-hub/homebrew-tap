class Boardreader < Formula
  desc "Identify, read and flash Arduino, STM32, ESP32 and Raspberry Pi Pico boards"
  homepage "https://boardreader.sanchitthareja.dev"
  # Kept packed: Homebrew rewrites library paths of files unpacked during install, which would
  # break the finished app's code signature. post_install unpacks it after that step.
  url "https://boardreader.sanchitthareja.dev/BoardReader-1.0.0-macos-arm64.tar.gz", using: :nounzip
  version "1.0.0"
  sha256 "eee15d8a86fa2130130bea3fc94fccb8efd10c6d6b8bfc230a4dcc775d9e822a"

  depends_on arch: :arm64
  depends_on macos: :big_sur

  def install
    # Installed by Homebrew rather than a browser, so macOS never quarantines it and shows no
    # "Apple could not verify…" warning.
    libexec.install Dir["*.tar.gz"].first => "BoardReader.tar.gz"
    (bin/"boardreader").write <<~SH
      #!/bin/bash
      exec open "#{opt_prefix}/Board Reader.app" --args "$@"
    SH
  end

  def post_install
    app = prefix/"Board Reader.app"
    rm_r app if app.exist?
    system "tar", "-xzf", libexec/"BoardReader.tar.gz", "-C", prefix
  end

  def caveats
    <<~EOS
      Open Board Reader:
        boardreader

      To find it in Launchpad and Spotlight, link it into your Applications folder:
        mkdir -p ~/Applications && ln -sf "#{opt_prefix}/Board Reader.app" ~/Applications/

      On first launch, pick the board families you use; their support downloads inside the app.
    EOS
  end

  test do
    app = prefix/"Board Reader.app"
    assert_path_exists app/"Contents/MacOS/Board Reader"
    system "codesign", "--verify", "--deep", "--strict", app
  end
end
