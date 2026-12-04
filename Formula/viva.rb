class Viva < Formula
  desc "Build, package and live-reload Viva desktop applications"
  homepage "https://vivaui.dev"
  version "0.6.12"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/vivaui/viva/releases/download/v0.6.12/viva_v0.6.12_darwin_arm64.tar.gz"
      sha256 "cd7413ad94b6c9a55b95bc169fd0fc4057ee7f9783f549f5bdc776e82c7d96d2"
    end
    on_intel do
      url "https://github.com/vivaui/viva/releases/download/v0.6.12/viva_v0.6.12_darwin_amd64.tar.gz"
      sha256 "9ba000b68a61098a6764423a9ec06d72466dc45825e9f410eac623e5a9a6c124"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vivaui/viva/releases/download/v0.6.12/viva_v0.6.12_linux_arm64.tar.gz"
      sha256 "9aacf9ad3e7c03d7a37623e0f98fc16a83adcfc803f1b56d49c8098dc5c14913"
    end
    on_intel do
      url "https://github.com/vivaui/viva/releases/download/v0.6.12/viva_v0.6.12_linux_amd64.tar.gz"
      sha256 "2bf3867004161ff8284af780abcda395f95e2c39d9da673b4a2215f6580b503d"
    end
  end

  def install
    bin.install "viva"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/viva version")
  end
end
