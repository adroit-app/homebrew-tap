class AcpAdapter < Formula
  desc "Make coding agents speak the Agent Client Protocol"
  homepage "https://github.com/adroit-app/acp-adapter"
  version "0.12.0"
  license "MIT"

  # The release attaches the program prebuilt for each target;
  # .github/workflows/update.yml moves every url and sha256 to a new release.
  on_macos do
    depends_on arch: :arm64

    url "https://github.com/adroit-app/acp-adapter/releases/download/v#{version}/acp-adapter-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "93b72b99a496f1f52e0d25346619f756693f4bab0fc398595592593cbd0efe63"
  end

  on_linux do
    on_intel do
      url "https://github.com/adroit-app/acp-adapter/releases/download/v#{version}/acp-adapter-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "81258968158aba4ad00cd3b22c2c71a73bb3a52423166451b65bd72697ec87c5"
    end
    on_arm do
      url "https://github.com/adroit-app/acp-adapter/releases/download/v#{version}/acp-adapter-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "685d11c42090e0a4bc6438399f98b7c8cdae2dfe711afa585958afbcd8b52e55"
    end
  end

  def install
    bin.install "acp-adapter"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acp-adapter --version")
  end
end
