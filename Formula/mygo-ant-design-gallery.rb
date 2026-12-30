# typed: false
# frozen_string_literal: true

# mygo-ant-design-gallery 的 Homebrew formula。
#
# 由 tools/pkgmeta 依据 Release 的 SHA256SUMS 生成；发布新版本时在 tap 仓库
# （homebrew-tap/Formula/mygo-ant-design-gallery.rb）覆盖此文件即可。
class MygoAntDesignGallery < Formula
  desc "Ant Design style widget library gallery for MyGo (Go native UI)"
  homepage "https://lishuangquan1987.github.io/mygo-antdesign/"
  version "2.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v2.0.1/mygo-ant-design-gallery-2.0.1-darwin-arm64.zip"
      sha256 "925db486f3e49874fb9d05c9a8d379d8d02fe4c61856ab3601609b86cebe17e8"
    end
    on_intel do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v2.0.1/mygo-ant-design-gallery-2.0.1-darwin-amd64.zip"
      sha256 "7277edd55d021a38a9e8d64127a920f1b8616c0e9c3810332eff6a7e6864c4ed"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v2.0.1/mygo-ant-design-gallery-2.0.1-linux-amd64.tar.gz"
      sha256 "38916f471831a78508168ebdeee7ff17f1098433e41bb8c7fdd599038abf9ca4"
    end
    on_arm do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v2.0.1/mygo-ant-design-gallery-2.0.1-linux-arm64.tar.gz"
      sha256 "c59c8b95003627c6036e3fc0687492706c83e1eed77927fa969d1064a972d02c"
    end
  end

  def install
    bin.install "mygo-ant-design-gallery"
  end

  test do
    assert_predicate bin/"mygo-ant-design-gallery", :exist?
  end
end
