class Setupproof < Formula
  desc "Run README setup commands from a clean checkout before contributors copy them"
  homepage "https://setupproof.github.io/setupproof/"
  version "0.1.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/setupproof/setupproof/releases/download/v0.1.3/setupproof_0.1.3_darwin_arm64.tar.gz"
      sha256 "1bc012c449e16c25f49c963daccb598d784a044560c9cf2bc338cb52409ed6c7"
    end

    on_intel do
      url "https://github.com/setupproof/setupproof/releases/download/v0.1.3/setupproof_0.1.3_darwin_amd64.tar.gz"
      sha256 "1af6cd768e5ab0a846b20cdff948db7b7dc0fcfaaf7db958b2bcea27ea59a678"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/setupproof/setupproof/releases/download/v0.1.3/setupproof_0.1.3_linux_arm64.tar.gz"
      sha256 "cc51f75186d97d254f6ab5bb26f84b14c90c08370fc9e7dd14d5957b569b94fd"
    end

    on_intel do
      url "https://github.com/setupproof/setupproof/releases/download/v0.1.3/setupproof_0.1.3_linux_amd64.tar.gz"
      sha256 "914a0399d152764a110ee126fe3d618dd3881686bae7f85a5d5c1c9f5aa416ce"
    end
  end

  def install
    bin.install "setupproof"
    pkgshare.install "LICENSE", "NOTICE"
  end

  test do
    assert_match "setupproof #{version}", shell_output("#{bin}/setupproof --version")
  end
end
