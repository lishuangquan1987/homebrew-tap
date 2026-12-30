# typed: false
# frozen_string_literal: true

# mygo-ant-design-gallery 的 Homebrew formula。
#
# 由 tools/pkgmeta 依据 Release 的 SHA256SUMS 生成；发布新版本时在 tap 仓库
# （homebrew-tap/Formula/mygo-ant-design-gallery.rb）覆盖此文件即可。
class MygoAntDesignGallery < Formula
  desc "Ant Design style widget library gallery for MyGo (Go native UI)"
  homepage "https://lishuangquan1987.github.io/mygo-antdesign/"
  version "2.0.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v2.0.2/mygo-ant-design-gallery-2.0.2-darwin-arm64.zip"
      sha256 "96d4068302ea2d8dc4eb9733cbf167fba743fb8c5d746b17317178296f16fb90"
    end
    on_intel do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v2.0.2/mygo-ant-design-gallery-2.0.2-darwin-amd64.zip"
      sha256 "fd4400625da2ba98f8a24b3a9c53215ff78359ae09b2544e691b5739a0ca1217"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v2.0.2/mygo-ant-design-gallery-2.0.2-linux-amd64.tar.gz"
      sha256 "4c6aa472c96dddec45d637d86a2b4ea2459499a33c286047cbdaced0505d6006"
    end
    on_arm do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v2.0.2/mygo-ant-design-gallery-2.0.2-linux-arm64.tar.gz"
      sha256 "793021c0a1189e8c760c9b5564b77f5565bad9606e7d7fa5e695eff2f6855973"
    end
  end

  def install
    bin.install "mygo-ant-design-gallery"
  end

  test do
    assert_predicate bin/"mygo-ant-design-gallery", :exist?
  end
end
