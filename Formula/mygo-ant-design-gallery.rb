# typed: false
# frozen_string_literal: true

# mygo-ant-design-gallery 的 Homebrew formula。
#
# 由 scripts/pkgmeta 依据 Release 的 SHA256SUMS 生成；发布新版本时在 tap 仓库
# （homebrew-tap/Formula/mygo-ant-design-gallery.rb）覆盖此文件即可。
class MygoAntDesignGallery < Formula
  desc "Ant Design style widget library gallery for MyGo (Go native UI)"
  homepage "https://lishuangquan1987.github.io/mygo-antdesign/"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v0.6.0/mygo-ant-design-gallery-0.6.0-darwin-arm64.zip"
      sha256 "bd510d78a36fdac35389e1224873e332bb0c0a364e430a0fc1f4cb3f180f8d0d"
    end
    on_intel do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v0.6.0/mygo-ant-design-gallery-0.6.0-darwin-amd64.zip"
      sha256 "5c7aada55ce96802dd58c6f9f07f75ff9bedbc347d8e862b0e4e7544eabae186"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v0.6.0/mygo-ant-design-gallery-0.6.0-linux-amd64.tar.gz"
      sha256 "b5ab9210bb3a686654dc88aa5253ab023aa552840bb98ef2bf097e0988d85048"
    end
    on_arm do
      url "https://github.com/lishuangquan1987/mygo-antdesign/releases/download/v0.6.0/mygo-ant-design-gallery-0.6.0-linux-arm64.tar.gz"
      sha256 "0d682c7cfd9427c50879c72bf5b21aace237c7d520743cda2e9b38afea7677c2"
    end
  end

  def install
    bin.install "mygo-ant-design-gallery"
  end

  test do
    assert_predicate bin/"mygo-ant-design-gallery", :exist?
  end
end
