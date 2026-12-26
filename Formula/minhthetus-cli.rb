class MinhthetusCli < Formula
  desc "A professional, high-performance CLI for developer productivity"
  homepage "https://github.com/MinhTuLeHoang/minhthetus-cli"
  version "1.17.3"
  license "ISC"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/MinhTuLeHoang/minhthetus-cli/releases/download/v#{version}/minhthetus-cli-darwin-arm64.tar.gz"
      sha256 "44733308f9a31313c014707d3a7cea8a97b7f2924d1219beef339fb99798e9b5"
    else
      url "https://github.com/MinhTuLeHoang/minhthetus-cli/releases/download/v#{version}/minhthetus-cli-darwin-amd64.tar.gz"
      sha256 "bd58486fbc31199381a4ec51b6eceb5799a46ec9b9b329e635bd4d80c04e47db"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/MinhTuLeHoang/minhthetus-cli/releases/download/v#{version}/minhthetus-cli-linux-amd64.tar.gz"
      sha256 "d7a4acf7ff29a14628255560da1d3174dfafc228f9231275a79c35feb9b8a9fe"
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
