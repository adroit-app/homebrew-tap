class AcpAdapter < Formula
  desc "Make coding agents speak the Agent Client Protocol"
  homepage "https://github.com/adroit-app/acp-adapter"
  version "0.24.0"
  license "MIT"

  # The release attaches the program prebuilt for each target;
  # .github/workflows/update.yml moves every url and sha256 to a new release.
  on_macos do
    depends_on arch: :arm64

    url "https://github.com/adroit-app/acp-adapter/releases/download/v#{version}/acp-adapter-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "eb83c2dd88f9b491ea1ecb0b8d287e81badb7e989f251d63573170375b6bcac5"
  end

  on_linux do
    on_intel do
      url "https://github.com/adroit-app/acp-adapter/releases/download/v#{version}/acp-adapter-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3aa8e0eb3bc9b03c0d73b6de7224591592efb2b34d239c534d543af67f48b1d4"
    end
    on_arm do
      url "https://github.com/adroit-app/acp-adapter/releases/download/v#{version}/acp-adapter-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f66a98d92f180776103f66f20b3ff9a4e9b0c0cca48272018ca70ee4fc710e57"
    end
  end

  def install
    bin.install "acp-adapter"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acp-adapter --version")
  end
end
