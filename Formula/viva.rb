class Viva < Formula
  desc "Build, package and live-reload Viva desktop applications"
  homepage "https://vivaui.dev"
  version "0.7.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/vivaui/viva/releases/download/v0.7.1/viva_v0.7.1_darwin_arm64.tar.gz"
      sha256 "2d1cddf21c351e55990f5a4015ea7ed64289cbf98c68307924e6e8593b4ca4c0"
    end
    on_intel do
      url "https://github.com/vivaui/viva/releases/download/v0.7.1/viva_v0.7.1_darwin_amd64.tar.gz"
      sha256 "44d86b0421e6db1dc5e1db8168670b2c808433b346aed25be3bf44fe161fae1d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vivaui/viva/releases/download/v0.7.1/viva_v0.7.1_linux_arm64.tar.gz"
      sha256 "80b8f1f7c2f7a5f58f6b85ba7ff3f39a219c4b6a122d428286f9d488e2a78666"
    end
    on_intel do
      url "https://github.com/vivaui/viva/releases/download/v0.7.1/viva_v0.7.1_linux_amd64.tar.gz"
      sha256 "826441f5488a9bc904f6006a4d1883eda884c33b135e05c948b67e026d67b7c6"
    end
  end

  def install
    bin.install "viva"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/viva version")
  end
end
