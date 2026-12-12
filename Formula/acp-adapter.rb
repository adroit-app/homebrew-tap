class AcpAdapter < Formula
  desc "Make coding agents speak the Agent Client Protocol"
  homepage "https://github.com/adroit-app/acp-adapter"
  version "0.15.0"
  license "MIT"

  # The release attaches the program prebuilt for each target;
  # .github/workflows/update.yml moves every url and sha256 to a new release.
  on_macos do
    depends_on arch: :arm64

    url "https://github.com/adroit-app/acp-adapter/releases/download/v#{version}/acp-adapter-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "98e0d429b27809de0dcb72cd3588a89d7234bde040625f25191c68e0244fc3a6"
  end

  on_linux do
    on_intel do
      url "https://github.com/adroit-app/acp-adapter/releases/download/v#{version}/acp-adapter-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "70b115cc6436ab7fcab4b45136630b700b2e87b6422bf3e187047748bc32895c"
    end
    on_arm do
      url "https://github.com/adroit-app/acp-adapter/releases/download/v#{version}/acp-adapter-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "712cbb3469c4ad2f910d1f44c197ae0f82ab60ac6c79f5987445384bdf5eab56"
    end
  end

  def install
    bin.install "acp-adapter"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acp-adapter --version")
  end
end
