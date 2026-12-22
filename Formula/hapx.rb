class Hapx < Formula
  VERSION = "0.0.1-alpha.2".freeze
  MACOS_ARM64_SHA256 = "5139dd7f1bd1fc2ef6ad56384603ef35a210f6f056d7ce7fb0860dedcf5c4885".freeze
  LINUX_X86_64_SHA256 = "3b60dfbc1a10f12d9300eeb0ebed1a717e616e7ab76a9936fe9ff3c845bc7ce4".freeze

  desc "Command-line tools for HarmonyOS development"
  homepage "https://github.com/ockhamliu/hapx"
  version VERSION

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/ockhamliu/hapx/releases/download/v#{VERSION}/hapx-#{VERSION}-aarch64-apple-darwin.tar.gz"
      sha256 MACOS_ARM64_SHA256
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/ockhamliu/hapx/releases/download/v#{VERSION}/hapx-#{VERSION}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 LINUX_X86_64_SHA256
    end
  end

  def install
    bin.install "hapx"
    generate_completions_from_executable(bin/"hapx", "shellenv", shells: [:bash, :zsh, :fish])
  end

  def caveats
    <<~EOS
      Check the selected DevEco toolchain with `hapx toolchain current`.
      Register an installation if needed, for example on macOS:
        hapx toolchain link "/Applications/DevEco-Studio.app"
      Set a preferred toolchain with `hapx toolchain default <NAME>`.
      Enable the optional agent skill with `hapx agent skill install`.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hapx --version")
  end
end
