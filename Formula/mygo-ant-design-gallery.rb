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
      sha256 "a00b5749f52f9cd3a96c01c74fbfe50fe0e4a28124d0a6630b456cd3ded88aa9"
    end
    on_intel do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v0.7.0/mygo-ant-design-gallery-0.7.0-darwin-amd64.zip"
      sha256 "2cb0d6a7efeccfeaa61f09dd3fb028a52947a0d67d75179870b318154b37dd69"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v0.7.0/mygo-ant-design-gallery-0.7.0-linux-amd64.tar.gz"
      sha256 "3e289aacba238d273cd7d06e1230d0fef7c4f80ef257f760bc7d9af10461f6a1"
    end
    on_arm do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v0.7.0/mygo-ant-design-gallery-0.7.0-linux-arm64.tar.gz"
      sha256 "8abc05ae3847f71e9f53088fbf1620ade92e717c40116a1396464feef2d30f9a"
    end
  end

  def install
    bin.install "mygo-ant-design-gallery"
  end

  test do
    assert_predicate bin/"mygo-ant-design-gallery", :exist?
  end
end
