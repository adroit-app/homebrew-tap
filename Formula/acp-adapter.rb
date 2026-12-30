class AcpAdapter < Formula
  desc "Make coding agents speak the Agent Client Protocol"
  homepage "https://github.com/adroit-app/acp-adapter"
  version "0.26.2"
  license "MIT"

  # The release attaches the program prebuilt for each target;
  # .github/workflows/update.yml moves every url and sha256 to a new release.
  on_macos do
    depends_on arch: :arm64

    url "https://github.com/adroit-app/acp-adapter/releases/download/v#{version}/acp-adapter-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "ca6bfe700cefebbb331f6c46e5775e0e017cbcfb161e60a0af49fcfa460529c6"
  end

  on_linux do
    on_intel do
      url "https://github.com/adroit-app/acp-adapter/releases/download/v#{version}/acp-adapter-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9e925708f6821466f495015bcf296d67b09abb5151f0084fb16ab819ee355c9b"
    end
    on_arm do
      url "https://github.com/adroit-app/acp-adapter/releases/download/v#{version}/acp-adapter-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b988203234612c93957fe2951fa9b0dda3f9323e3f494e76d055c1c75d460295"
    end
  end

  def install
    bin.install "acp-adapter"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acp-adapter --version")
  end
end
