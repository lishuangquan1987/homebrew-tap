# typed: false
# frozen_string_literal: true

# mygo-ant-design-gallery 的 Homebrew formula。
#
# 由 tools/pkgmeta 依据 Release 的 SHA256SUMS 生成；发布新版本时在 tap 仓库
# （homebrew-tap/Formula/mygo-ant-design-gallery.rb）覆盖此文件即可。
class MygoAntDesignGallery < Formula
  desc "Ant Design style widget library gallery for MyGo (Go native UI)"
  homepage "https://lishuangquan1987.github.io/mygo-antdesign/"
  version "2.0.0-rc.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v2.0.0-rc.2/mygo-ant-design-gallery-2.0.0-rc.2-darwin-arm64.zip"
      sha256 "80fcc199631baeeea952aec22bcfa6f176dfd4f0ce11e08636d35f669a62ab77"
    end
    on_intel do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v2.0.0-rc.2/mygo-ant-design-gallery-2.0.0-rc.2-darwin-amd64.zip"
      sha256 "b85a81013fe79915ff1c2473e807c4450e3bf71859dcfcd2cdbb1e1ab78f6c9b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v2.0.0-rc.2/mygo-ant-design-gallery-2.0.0-rc.2-linux-amd64.tar.gz"
      sha256 "5ceafa06c7fe70f52c343e5afb8887f032e613cc2b33635b50d309d6c174f0c0"
    end
    on_arm do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v2.0.0-rc.2/mygo-ant-design-gallery-2.0.0-rc.2-linux-arm64.tar.gz"
      sha256 "4f8eb2a74399a05bc515ec0b2939f6facd62d4f5d87195b0f4cf4eb26a79eeb7"
    end
  end

  def install
    bin.install "mygo-ant-design-gallery"
  end

  test do
    assert_predicate bin/"mygo-ant-design-gallery", :exist?
  end
end
