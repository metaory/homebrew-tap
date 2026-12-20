class WhichkeyMac < Formula
  desc "Show the keyboard shortcuts on this Mac"
  homepage "https://github.com/metaory/whichkey-mac"
  url "https://github.com/metaory/whichkey-mac/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "204b59edfbf7f77bbe3b1645213b9ae6a576dc27b307a236bc059d9de60743b5"
  license "MIT"
  head "https://github.com/metaory/whichkey-mac.git", branch: "master"

  depends_on :macos

  def install
    system "make"
    prefix.install "WhichKey.app"
  end

  service do
    run [opt_prefix/"WhichKey.app/Contents/MacOS/whichkey"]
    keep_alive true
    process_type :interactive
  end

  def caveats
    <<~EOS
      If WhichKey was installed with `make install`, run `make uninstall` first.
      Both launch agents register the same hotkey.
    EOS
  end
end
