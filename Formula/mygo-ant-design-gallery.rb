# typed: false
# frozen_string_literal: true

# mygo-ant-design-gallery 的 Homebrew formula。
#
# 由 tools/pkgmeta 依据 Release 的 SHA256SUMS 生成；发布新版本时在 tap 仓库
# （homebrew-tap/Formula/mygo-ant-design-gallery.rb）覆盖此文件即可。
class MygoAntDesignGallery < Formula
  desc "Ant Design style widget library gallery for MyGo (Go native UI)"
  homepage "https://lishuangquan1987.github.io/mygo-antdesign/"
  version "0.7.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v0.7.1/mygo-ant-design-gallery-0.7.1-darwin-arm64.zip"
      sha256 "e8688b26472ad5348d148a63b54057d0f085a2efff4f80f7c7fdbac1d8edb585"
    end
    on_intel do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v0.7.1/mygo-ant-design-gallery-0.7.1-darwin-amd64.zip"
      sha256 "75bcad3725c4765e585321a2510160446898ae993390b3bfa7067f81a314a5ca"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v0.7.1/mygo-ant-design-gallery-0.7.1-linux-amd64.tar.gz"
      sha256 "0245c90f6514a19925b33e1f12d0552661c4ca700673179d10cf260bf9188940"
    end
    on_arm do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v0.7.1/mygo-ant-design-gallery-0.7.1-linux-arm64.tar.gz"
      sha256 "573fb34794a345a0ce13403f74d956ba9d78e1c4b4a075270ab6bf67234caf0a"
    end
  end

  def install
    bin.install "mygo-ant-design-gallery"
  end

  test do
    assert_predicate bin/"mygo-ant-design-gallery", :exist?
  end
end
