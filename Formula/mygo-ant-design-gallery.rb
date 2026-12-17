# typed: false
# frozen_string_literal: true

# mygo-ant-design-gallery 的 Homebrew formula。
#
# 由 tools/pkgmeta 依据 Release 的 SHA256SUMS 生成；发布新版本时在 tap 仓库
# （homebrew-tap/Formula/mygo-ant-design-gallery.rb）覆盖此文件即可。
class MygoAntDesignGallery < Formula
  desc "Ant Design style widget library gallery for MyGo (Go native UI)"
  homepage "https://lishuangquan1987.github.io/mygo-antdesign/"
  version "2.0.0-rc.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v2.0.0-rc.1/mygo-ant-design-gallery-2.0.0-rc.1-darwin-arm64.zip"
      sha256 "f779b8db1142ad08a8d56b9ccd60061b3932628175cdc2026675669dd0e9a839"
    end
    on_intel do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v2.0.0-rc.1/mygo-ant-design-gallery-2.0.0-rc.1-darwin-amd64.zip"
      sha256 "f6f6bdc94e663bf4b5718bbab90c94d3d99717bb963738c1183e18b38d48c2ab"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v2.0.0-rc.1/mygo-ant-design-gallery-2.0.0-rc.1-linux-amd64.tar.gz"
      sha256 "8b9a248cda15782095f8338146d45043b4640512529fb74e84cdb1dc2aa3d210"
    end
    on_arm do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v2.0.0-rc.1/mygo-ant-design-gallery-2.0.0-rc.1-linux-arm64.tar.gz"
      sha256 "f74a9cd9b9efbf905eb9043b1b21b9d32e6989b915c3b50925d5a746114377c2"
    end
  end

  def install
    bin.install "mygo-ant-design-gallery"
  end

  test do
    assert_predicate bin/"mygo-ant-design-gallery", :exist?
  end
end
