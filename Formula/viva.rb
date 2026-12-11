class Viva < Formula
  desc "Build, package and live-reload Viva desktop applications"
  homepage "https://vivaui.dev"
  version "0.7.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/vivaui/viva/releases/download/v0.7.0/viva_v0.7.0_darwin_arm64.tar.gz"
      sha256 "f07855e033315e6b196fcd524a7570e306bb971f6e238b5a8b80d2844352d38d"
    end
    on_intel do
      url "https://github.com/vivaui/viva/releases/download/v0.7.0/viva_v0.7.0_darwin_amd64.tar.gz"
      sha256 "6adc93c55c1101bb92f0e1988c6d4032868931d753891d68d330fb221f91433b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vivaui/viva/releases/download/v0.7.0/viva_v0.7.0_linux_arm64.tar.gz"
      sha256 "f493b0bc7a6c242aded48729dea094f5df7e897a0aec2219bd03ffa497bdc519"
    end
    on_intel do
      url "https://github.com/vivaui/viva/releases/download/v0.7.0/viva_v0.7.0_linux_amd64.tar.gz"
      sha256 "b6df59b499308ecd0ab26fc8a88da1b66feb43709dbb59a681e4a8d8cc2143fa"
    end
  end

  def install
    bin.install "viva"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/viva version")
  end
end
