class AcpAdapter < Formula
  desc "Make coding agents speak the Agent Client Protocol"
  homepage "https://github.com/adroit-app/acp-adapter"
  version "0.16.0"
  license "MIT"

  # The release attaches the program prebuilt for each target;
  # .github/workflows/update.yml moves every url and sha256 to a new release.
  on_macos do
    depends_on arch: :arm64

    url "https://github.com/adroit-app/acp-adapter/releases/download/v#{version}/acp-adapter-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "c68bb2b9b3d0db2a272cb7716af0e52089ef19e89661a204081a4dfef9238e98"
  end

  on_linux do
    on_intel do
      url "https://github.com/adroit-app/acp-adapter/releases/download/v#{version}/acp-adapter-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ec436fffe232db5a7488a4ea355657f7ac0d6793069e0bb13fadc748f5463c68"
    end
    on_arm do
      url "https://github.com/adroit-app/acp-adapter/releases/download/v#{version}/acp-adapter-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "07deea0309b3681f4800f299918514d4ea04eed84e6f793e0f67c9eb3b5733dd"
    end
  end

  def install
    bin.install "acp-adapter"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acp-adapter --version")
  end
end
