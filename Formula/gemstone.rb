class Gemstone < Formula
  desc "Pearl (PRL) miner for Apple silicon GPUs, with a disclosed 1% developer fee"
  homepage "https://satoramoto.com"
  url "https://github.com/satoramoto/homebrew-tap/releases/download/gemstone-v0.1.0/gemstone-0.1.0-macos-arm64.tar.gz"
  sha256 "c31c4f829a6310f8a79f2791033d0ab69b64f0e9cf1327ac0fb456cffe22164e"
  version "0.1.0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    # The tarball holds gemstone-<version>/gemstone (signed and notarized), plus macOS
    # AppleDouble entries that are ignored.
    binary = Dir["**/gemstone"].reject { |path| File.basename(path).start_with?("._") }.first
    bin.install binary => "gemstone"
  end

  def caveats
    <<~EOS
      Gemstone has a 1% developer fee: 1 minute in every 100 minutes of mining is mined
      for the developer's address on the same pool you choose. It says so when it starts and
      when each fee minute begins and ends.

      Start mining (Kryptex is one of the built-in pools; `gemstone pools` lists them all):
        gemstone mine --algo prl -o kryptex -u YOUR_PRL_ADDRESS.WORKER
    EOS
  end

  test do
    # Any command needs a GPU except the usage text, which is printed for no command.
    assert_match "usage", shell_output("#{bin}/gemstone 2>&1", nil)
  end
end
