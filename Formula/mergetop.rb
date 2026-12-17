# typed: false
# frozen_string_literal: true

class Mergetop < Formula
  desc "GitHub pull request throughput in your terminal"
  homepage "https://github.com/gregmushen/mergetop"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gregmushen/mergetop/releases/download/v0.1.0/mergetop_0.1.0_darwin_arm64.tar.gz"
      sha256 "43d2c595cce19705dd36d3147638761027ac2e8fb71bba97140fd8a90d534d56"
    else
      url "https://github.com/gregmushen/mergetop/releases/download/v0.1.0/mergetop_0.1.0_darwin_amd64.tar.gz"
      sha256 "3bd74b9518a103bd7eb5b3706eba0313df9432b3005d7bcd3100a7dfd683d6f9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gregmushen/mergetop/releases/download/v0.1.0/mergetop_0.1.0_linux_arm64.tar.gz"
      sha256 "7f08e815c391d4e7ae1ffa69fbf5f40ca35d72b2f24750532ef2ceda8d83b8df"
    else
      url "https://github.com/gregmushen/mergetop/releases/download/v0.1.0/mergetop_0.1.0_linux_amd64.tar.gz"
      sha256 "d35b52d764fe93f40b6095d15d18a0f84d0a041cb8bc098101271d10616452ce"
    end
  end

  def install
    bin.install "mergetop"
  end

  test do
    system "#{bin}/mergetop", "--version"
  end
end
