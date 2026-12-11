# typed: false
# frozen_string_literal: true

# mygo-ant-design-gallery 的 Homebrew formula。
#
# 由 tools/pkgmeta 依据 Release 的 SHA256SUMS 生成；发布新版本时在 tap 仓库
# （homebrew-tap/Formula/mygo-ant-design-gallery.rb）覆盖此文件即可。
class MygoAntDesignGallery < Formula
  desc "Ant Design style widget library gallery for MyGo (Go native UI)"
  homepage "https://lishuangquan1987.github.io/mygo-antdesign/"
  version "1.0.0-preview4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v1.0.0-preview4/mygo-ant-design-gallery-1.0.0-preview4-darwin-arm64.zip"
      sha256 "39eb70c5952e3a3c55d8f44f1a1db08097c63b63da2112f5421b6e7fd78008a3"
    end
    on_intel do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v1.0.0-preview4/mygo-ant-design-gallery-1.0.0-preview4-darwin-amd64.zip"
      sha256 "be38eca4e64e2107412379ccf26ee941ca6d0305905fb6b27e2aac8fa31cf9ae"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v1.0.0-preview4/mygo-ant-design-gallery-1.0.0-preview4-linux-amd64.tar.gz"
      sha256 "a2adaa9ea278333263b04cd6f9c80c5ad82a6f00e815dedb4c6703b88bbe634c"
    end
    on_arm do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v1.0.0-preview4/mygo-ant-design-gallery-1.0.0-preview4-linux-arm64.tar.gz"
      sha256 "6e4f3312f40ddc33b048719ad036b3dbd2517e3421affdf34f49b893ed5d2106"
    end
  end

  def install
    bin.install "mygo-ant-design-gallery"
  end

  test do
    assert_predicate bin/"mygo-ant-design-gallery", :exist?
  end
end
