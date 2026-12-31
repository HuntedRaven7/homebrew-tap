class Voxtype < Formula
  desc "Push-to-talk voice-to-text for Wayland compositors"
  homepage "https://voxtype.io"
  version "2.0.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    url "https://github.com/peteonrails/voxtype/releases/download/v2.0.0/voxtype-2.0.0-macos-universal"
    sha256 "d0e6cb251faa3f7171a4c25ec8f06bec6891cad7bce043a526754376db78416f"
  end

  on_linux do
    on_intel do
      url "https://github.com/peteonrails/voxtype/releases/download/v2.0.0/voxtype-2.0.0-linux-x86_64"
      sha256 "34e097e00f46ffc45d16fbbd5511cf931986159349102cecc4c90f6782ba91de"
    end
    on_arm do
      url "https://github.com/peteonrails/voxtype/releases/download/v2.0.0/voxtype-2.0.0-linux-aarch64"
      sha256 "7f820d448fd50e603751a5ae7bc6c52dedde3b2ea82817991b0c9e552e8243b4"
    end
  end

  def install
    bin.install Dir["voxtype-*"].first => "voxtype"
  end

  def caveats
    <<~EOS
      Download a model and set up voxtype with:
        voxtype setup --download

      On Wayland, install a typing backend such as wtype.
    EOS
  end

  test do
    assert_match "voxtype", shell_output("#{bin}/voxtype --version")
  end
end
