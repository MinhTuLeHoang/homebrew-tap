class MinhthetusCli < Formula
  desc "A professional, high-performance CLI for developer productivity"
  homepage "https://github.com/MinhTuLeHoang/minhthetus-cli"
  version "1.17.2"
  license "ISC"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/MinhTuLeHoang/minhthetus-cli/releases/download/v#{version}/minhthetus-cli-darwin-arm64.tar.gz"
      sha256 "c0c04dc529efa623d1a57288a0e209d517e98cb0f55653f8cbbd02924cd05c1b"
    else
      url "https://github.com/MinhTuLeHoang/minhthetus-cli/releases/download/v#{version}/minhthetus-cli-darwin-amd64.tar.gz"
      sha256 "6c31c32bd0e7be5b1eee1db7452d693ef6ffe703103d11b8ec1a95d370812dd5"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/MinhTuLeHoang/minhthetus-cli/releases/download/v#{version}/minhthetus-cli-linux-amd64.tar.gz"
      sha256 "7fc2ffff36bd0a0171cde2f2c419ee7c0c09c79b3184f4563aff6b95e9d0a55e"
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
