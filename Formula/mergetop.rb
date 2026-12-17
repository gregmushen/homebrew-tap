# typed: false
# frozen_string_literal: true

class Mergetop < Formula
  desc "GitHub pull request throughput in your terminal"
  homepage "https://github.com/gregmushen/mergetop"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gregmushen/mergetop/releases/download/v0.2.0/mergetop_0.2.0_darwin_arm64.tar.gz"
      sha256 "d471c34523cf812f0f3baef8ed8513966e9136c2a8b86277e3750a1eb347a34d"
    else
      url "https://github.com/gregmushen/mergetop/releases/download/v0.2.0/mergetop_0.2.0_darwin_amd64.tar.gz"
      sha256 "5735476094876496aeb01cb32c6e0e9e243873c673a650456f5ce726ee38e429"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gregmushen/mergetop/releases/download/v0.2.0/mergetop_0.2.0_linux_arm64.tar.gz"
      sha256 "a3dba65eb0c5a0b964fe68417dd644e13947bdc488056abf4ec54aece60f47ce"
    else
      url "https://github.com/gregmushen/mergetop/releases/download/v0.2.0/mergetop_0.2.0_linux_amd64.tar.gz"
      sha256 "2ce086d768b138d36c46ab0e14e61899e6320f8bd44d908a840abfdc356575b9"
    end
  end

  def install
    bin.install "mergetop"
  end

  test do
    system "#{bin}/mergetop", "--version"
  end
end
