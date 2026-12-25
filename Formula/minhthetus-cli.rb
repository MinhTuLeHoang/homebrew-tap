class MinhthetusCli < Formula
  desc "A professional, high-performance CLI for developer productivity"
  homepage "https://github.com/MinhTuLeHoang/minhthetus-cli"
  version "1.16.0"
  license "ISC"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/MinhTuLeHoang/minhthetus-cli/releases/download/v#{version}/minhthetus-cli-darwin-arm64.tar.gz"
      sha256 "70d29a4bc8aeb0c717c113f8db491d41a85371165fe8204f4e9b60389ce278db"
    else
      url "https://github.com/MinhTuLeHoang/minhthetus-cli/releases/download/v#{version}/minhthetus-cli-darwin-amd64.tar.gz"
      sha256 "77ab03d14f51aedf2d903f592f7b5008cf8e0a2d4292fd92f201828a4957c205"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/MinhTuLeHoang/minhthetus-cli/releases/download/v#{version}/minhthetus-cli-linux-amd64.tar.gz"
      sha256 "8924b066326bc949b7b7c0c9a3b8de576fa4987da451a667d353a290cf1e30c1"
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
