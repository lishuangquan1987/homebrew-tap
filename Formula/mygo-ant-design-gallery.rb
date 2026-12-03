# typed: false
# frozen_string_literal: true

# mygo-ant-design-gallery 的 Homebrew formula。
#
# 由 tools/pkgmeta 依据 Release 的 SHA256SUMS 生成；发布新版本时在 tap 仓库
# （homebrew-tap/Formula/mygo-ant-design-gallery.rb）覆盖此文件即可。
class MygoAntDesignGallery < Formula
  desc "Ant Design style widget library gallery for MyGo (Go native UI)"
  homepage "https://lishuangquan1987.github.io/mygo-antdesign/"
  version "0.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v0.6.1/mygo-ant-design-gallery-0.6.1-darwin-arm64.zip"
      sha256 "cb82b2022221cf1e26646e5b2564108197d42bb3edb7ac6ac7722d32d3f6b494"
    end
    on_intel do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v0.6.1/mygo-ant-design-gallery-0.6.1-darwin-amd64.zip"
      sha256 "4912e4e89ef09c7abdf63d17cf7de02981c88326fcfd119b3cbd4dd8736b0f72"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v0.6.1/mygo-ant-design-gallery-0.6.1-linux-amd64.tar.gz"
      sha256 "5827899cb9ec72f8e0208ecbc64da78f12f150761e351859ce6a28aaf79382bd"
    end
    on_arm do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v0.6.1/mygo-ant-design-gallery-0.6.1-linux-arm64.tar.gz"
      sha256 "61fc99227372dee5a26c6cc6a44bdfe98810e594142c92d052c65bee0ebc45df"
    end
  end

  def install
    bin.install "mygo-ant-design-gallery"
  end

  test do
    assert_predicate bin/"mygo-ant-design-gallery", :exist?
  end
end
