# typed: false
# frozen_string_literal: true

# mygo-ant-design-gallery 的 Homebrew formula。
#
# 由 tools/pkgmeta 依据 Release 的 SHA256SUMS 生成；发布新版本时在 tap 仓库
# （homebrew-tap/Formula/mygo-ant-design-gallery.rb）覆盖此文件即可。
class MygoAntDesignGallery < Formula
  desc "Ant Design style widget library gallery for MyGo (Go native UI)"
  homepage "https://lishuangquan1987.github.io/mygo-antdesign/"
  version "1.0.0-preview3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v1.0.0-preview3/mygo-ant-design-gallery-1.0.0-preview3-darwin-arm64.zip"
      sha256 "99d353da812a05a5e8d8296d298aa688ab9e6367e4e29293986f1473dec656fa"
    end
    on_intel do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v1.0.0-preview3/mygo-ant-design-gallery-1.0.0-preview3-darwin-amd64.zip"
      sha256 "dc8ad87dadd74e79fedcd826873462a013f6e45aca33b9d2ed933f3eb0da7424"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v1.0.0-preview3/mygo-ant-design-gallery-1.0.0-preview3-linux-amd64.tar.gz"
      sha256 "79a34f257f8b4a1e7d5ced076f7193b6579200d7012c4c1543886dc924a505e2"
    end
    on_arm do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v1.0.0-preview3/mygo-ant-design-gallery-1.0.0-preview3-linux-arm64.tar.gz"
      sha256 "b6ca4dd22429c050727c9151e8a2f7886e5318cc9a4f914e63e1b3fedc6196d9"
    end
  end

  def install
    bin.install "mygo-ant-design-gallery"
  end

  test do
    assert_predicate bin/"mygo-ant-design-gallery", :exist?
  end
end
