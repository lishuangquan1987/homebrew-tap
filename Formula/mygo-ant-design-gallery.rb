# typed: false
# frozen_string_literal: true

# mygo-ant-design-gallery 的 Homebrew formula。
#
# 由 tools/pkgmeta 依据 Release 的 SHA256SUMS 生成；发布新版本时在 tap 仓库
# （homebrew-tap/Formula/mygo-ant-design-gallery.rb）覆盖此文件即可。
class MygoAntDesignGallery < Formula
  desc "Ant Design style widget library gallery for MyGo (Go native UI)"
  homepage "https://lishuangquan1987.github.io/mygo-antdesign/"
  version "2.0.0-rc3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v2.0.0-rc3/mygo-ant-design-gallery-2.0.0-rc3-darwin-arm64.zip"
      sha256 "066d0b2847801fa7eb05fbf021f143456958442f92e2c7369cab46243254e1fa"
    end
    on_intel do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v2.0.0-rc3/mygo-ant-design-gallery-2.0.0-rc3-darwin-amd64.zip"
      sha256 "c7624a89be04695e739aca6453e317574f4006a033e2025b72429d2a7661051b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v2.0.0-rc3/mygo-ant-design-gallery-2.0.0-rc3-linux-amd64.tar.gz"
      sha256 "5d077d1453661d52d150a6f7985e2e96e189bfc42775997dbb37b1ebc841aa82"
    end
    on_arm do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v2.0.0-rc3/mygo-ant-design-gallery-2.0.0-rc3-linux-arm64.tar.gz"
      sha256 "ce08caa34285b6e373edcf8e68615120ba52c3cecba8fe6823424ee110bfe1bc"
    end
  end

  def install
    bin.install "mygo-ant-design-gallery"
  end

  test do
    assert_predicate bin/"mygo-ant-design-gallery", :exist?
  end
end
