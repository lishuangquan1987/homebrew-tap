# typed: false
# frozen_string_literal: true

# mygo-ant-design-gallery 的 Homebrew formula。
#
# 由 tools/pkgmeta 依据 Release 的 SHA256SUMS 生成；发布新版本时在 tap 仓库
# （homebrew-tap/Formula/mygo-ant-design-gallery.rb）覆盖此文件即可。
class MygoAntDesignGallery < Formula
  desc "Ant Design style widget library gallery for MyGo (Go native UI)"
  homepage "https://lishuangquan1987.github.io/mygo-antdesign/"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v1.0.0/mygo-ant-design-gallery-1.0.0-darwin-arm64.zip"
      sha256 "10e12c69dec58cc5f56eb5a8e99aea1f22484be9bed4d8b39c45e7232f7a6e61"
    end
    on_intel do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v1.0.0/mygo-ant-design-gallery-1.0.0-darwin-amd64.zip"
      sha256 "2bab13df97be31285bb58c5d77c2443b026f44bcba1e1db0b04bb181e66023a4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v1.0.0/mygo-ant-design-gallery-1.0.0-linux-amd64.tar.gz"
      sha256 "047c91c334fae431d0832a484ce3b79a52bb12a98cb3604fa33008dc7574af63"
    end
    on_arm do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v1.0.0/mygo-ant-design-gallery-1.0.0-linux-arm64.tar.gz"
      sha256 "2dcf1277937e3daf4c05841608d22c9f339639b58cd27b6db9766433c5cd42b4"
    end
  end

  def install
    bin.install "mygo-ant-design-gallery"
  end

  test do
    assert_predicate bin/"mygo-ant-design-gallery", :exist?
  end
end
