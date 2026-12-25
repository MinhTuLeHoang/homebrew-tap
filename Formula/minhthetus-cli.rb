class MinhthetusCli < Formula
  desc "A professional, high-performance CLI for developer productivity"
  homepage "https://github.com/MinhTuLeHoang/minhthetus-cli"
  version "1.17.1"
  license "ISC"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/MinhTuLeHoang/minhthetus-cli/releases/download/v#{version}/minhthetus-cli-darwin-arm64.tar.gz"
      sha256 "a495358a4bb70280cec34cdea05c2cd49dfad3c002b3881d638e34a060fe0452"
    else
      url "https://github.com/MinhTuLeHoang/minhthetus-cli/releases/download/v#{version}/minhthetus-cli-darwin-amd64.tar.gz"
      sha256 "4f09eb11675eb08055f5d0e671a11218d3fadcd84883113467b734f32633102c"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/MinhTuLeHoang/minhthetus-cli/releases/download/v#{version}/minhthetus-cli-linux-amd64.tar.gz"
      sha256 "15e132d8b736724a57db69cfaf443d15677553ed577e5214ce28b53a8a2f2bff"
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
