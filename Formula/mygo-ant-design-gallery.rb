# typed: false
# frozen_string_literal: true

# mygo-ant-design-gallery 的 Homebrew formula。
#
# 由 tools/pkgmeta 依据 Release 的 SHA256SUMS 生成；发布新版本时在 tap 仓库
# （homebrew-tap/Formula/mygo-ant-design-gallery.rb）覆盖此文件即可。
class MygoAntDesignGallery < Formula
  desc "Ant Design style widget library gallery for MyGo (Go native UI)"
  homepage "https://lishuangquan1987.github.io/mygo-antdesign/"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v0.7.0/mygo-ant-design-gallery-0.7.0-darwin-arm64.zip"
      sha256 "2243d15ce50d5d17d027cb9ae9a5e87263e100e63da5612604c1bd8bf2fd4e01"
    end
    on_intel do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v0.7.0/mygo-ant-design-gallery-0.7.0-darwin-amd64.zip"
      sha256 "f008b826bb3fce2da9a3519f1be58a9b1a71239f78e6d858207a15bef7fbc885"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v0.7.0/mygo-ant-design-gallery-0.7.0-linux-amd64.tar.gz"
      sha256 "391c5803d7bb89f3884baf8c1c5583e77fc2e0ac6926150ba1892b8b21dce956"
    end
    on_arm do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v0.7.0/mygo-ant-design-gallery-0.7.0-linux-arm64.tar.gz"
      sha256 "987564b931ed749db55b60bfbe11d36653e8ce9ebc02a5399095c11161af35ab"
    end
  end

  def install
    bin.install "mygo-ant-design-gallery"
  end

  test do
    assert_predicate bin/"mygo-ant-design-gallery", :exist?
  end
end
