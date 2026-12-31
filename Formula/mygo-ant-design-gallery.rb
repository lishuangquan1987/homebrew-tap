# typed: false
# frozen_string_literal: true

# mygo-ant-design-gallery 的 Homebrew formula。
#
# 由 tools/pkgmeta 依据 Release 的 SHA256SUMS 生成；发布新版本时在 tap 仓库
# （homebrew-tap/Formula/mygo-ant-design-gallery.rb）覆盖此文件即可。
class MygoAntDesignGallery < Formula
  desc "Ant Design style widget library gallery for MyGo (Go native UI)"
  homepage "https://lishuangquan1987.github.io/mygo-antdesign/"
  version "2.0.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v2.0.3/mygo-ant-design-gallery-2.0.3-darwin-arm64.zip"
      sha256 "a229333899ccf45fbd2712854a12194420e76abcaeefd7c863fbd525c484b52b"
    end
    on_intel do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v2.0.3/mygo-ant-design-gallery-2.0.3-darwin-amd64.zip"
      sha256 "4ce9a115c84d9503604501c9783c71438b850e9bea6128b1e806307043b26b3a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v2.0.3/mygo-ant-design-gallery-2.0.3-linux-amd64.tar.gz"
      sha256 "755e64de2e2547c4f8232164f7920354196e1a0df4ca11769e0462a6515c2c3f"
    end
    on_arm do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v2.0.3/mygo-ant-design-gallery-2.0.3-linux-arm64.tar.gz"
      sha256 "23fe55346987e0964f739682d94586d134099d8d309f3d5bba60b09712067a9c"
    end
  end

  def install
    bin.install "mygo-ant-design-gallery"
  end

  test do
    assert_predicate bin/"mygo-ant-design-gallery", :exist?
  end
end
