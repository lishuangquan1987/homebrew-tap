# typed: false
# frozen_string_literal: true

# mygo-ant-design-gallery 的 Homebrew formula。
#
# 由 tools/pkgmeta 依据 Release 的 SHA256SUMS 生成；发布新版本时在 tap 仓库
# （homebrew-tap/Formula/mygo-ant-design-gallery.rb）覆盖此文件即可。
class MygoAntDesignGallery < Formula
  desc "Ant Design style widget library gallery for MyGo (Go native UI)"
  homepage "https://lishuangquan1987.github.io/mygo-antdesign/"
  version "1.0-preview1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v1.0-preview1/mygo-ant-design-gallery-1.0-preview1-darwin-arm64.zip"
      sha256 "e1b6e8369a40db7aa8d28745d35190b3a5258848f76d24b783c4bd4996268a4b"
    end
    on_intel do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v1.0-preview1/mygo-ant-design-gallery-1.0-preview1-darwin-amd64.zip"
      sha256 "030eaa80ce95fdea78c32c3b8b210af873de6819e6d8356b796129234c29abd6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v1.0-preview1/mygo-ant-design-gallery-1.0-preview1-linux-amd64.tar.gz"
      sha256 "e584152304799c525f7725cda183de7569a62bb3b7d7bf699bfdf2d55b19e86b"
    end
    on_arm do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v1.0-preview1/mygo-ant-design-gallery-1.0-preview1-linux-arm64.tar.gz"
      sha256 "2f4d15061b7c7f99ad32c3482016a97aa7bde2cd5f062544b5c0bc45a06232bc"
    end
  end

  def install
    bin.install "mygo-ant-design-gallery"
  end

  test do
    assert_predicate bin/"mygo-ant-design-gallery", :exist?
  end
end
