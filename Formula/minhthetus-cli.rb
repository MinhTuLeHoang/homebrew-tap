class MinhthetusCli < Formula
  desc "A professional, high-performance CLI for developer productivity"
  homepage "https://github.com/MinhTuLeHoang/minhthetus-cli"
  version "1.17.0"
  license "ISC"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/MinhTuLeHoang/minhthetus-cli/releases/download/v#{version}/minhthetus-cli-darwin-arm64.tar.gz"
      sha256 "027ee0de9b115e8823276b817f39c7b7f811fdc8ba6cac6dede0e743fa199ff1"
    else
      url "https://github.com/MinhTuLeHoang/minhthetus-cli/releases/download/v#{version}/minhthetus-cli-darwin-amd64.tar.gz"
      sha256 "398af6ff8c1aad51f743416d31618c6d30276b1cc173d416ba36c8a39c455070"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/MinhTuLeHoang/minhthetus-cli/releases/download/v#{version}/minhthetus-cli-linux-amd64.tar.gz"
      sha256 "0c8116b6ba53b94fc44ebe1bb2fef54322e0e32e89f0e432244945365f1ebf01"
    end
  end

  def install
    bin.install "minhthetus-cli"
    generate_completions_from_executable(bin/"minhthetus-cli", "completion")
  end

  def caveats
    <<~EOS
      To enable autocompletion automatically, please run minhthetus-cli once:
        minhthetus-cli

      If that does not work, you can force setting it up:
        minhthetus-cli setup-completion

      Then restart your terminal or run:
        source ~/.zshrc (for Zsh) or source ~/.bashrc (for Bash)
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/minhthetus-cli --version")
  end
end
