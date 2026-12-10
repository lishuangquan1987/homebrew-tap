# typed: false
# frozen_string_literal: true

# mygo-ant-design-gallery 的 Homebrew formula。
#
# 由 tools/pkgmeta 依据 Release 的 SHA256SUMS 生成；发布新版本时在 tap 仓库
# （homebrew-tap/Formula/mygo-ant-design-gallery.rb）覆盖此文件即可。
class MygoAntDesignGallery < Formula
  desc "Ant Design style widget library gallery for MyGo (Go native UI)"
  homepage "https://lishuangquan1987.github.io/mygo-antdesign/"
  version "1.0-preview2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v1.0-preview2/mygo-ant-design-gallery-1.0-preview2-darwin-arm64.zip"
      sha256 "db2f29034f6fd5791a0c9b063511fa85c3637999d816c8d2e02f3f6b2d5cbb01"
    end
    on_intel do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v1.0-preview2/mygo-ant-design-gallery-1.0-preview2-darwin-amd64.zip"
      sha256 "ef76b0acf7d14041da5b7c74e61f72d3e52c702255391a833bf98f906b684ec1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v1.0-preview2/mygo-ant-design-gallery-1.0-preview2-linux-amd64.tar.gz"
      sha256 "ecb9bf82bce683eac398ef216e0d6fd3306e083040fd8a7e12719561e3f3589c"
    end
    on_arm do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v1.0-preview2/mygo-ant-design-gallery-1.0-preview2-linux-arm64.tar.gz"
      sha256 "a7f6aaa7ff1024d8d317ce8ccc0160025796a57432815c6f22b55e55027d2b81"
    end
  end

  def install
    bin.install "mygo-ant-design-gallery"
  end

  test do
    assert_predicate bin/"mygo-ant-design-gallery", :exist?
  end
end
