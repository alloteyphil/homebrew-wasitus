class Wasitus < Formula
  desc "Was it us? Incident timeline and evidence-based verdict CLI"
  homepage "https://github.com/alloteyphil/wasitus"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/alloteyphil/wasitus/releases/download/v0.1.0/wasitus_0.1.0_darwin_arm64.tar.gz"
      sha256 "628d92838345ad9907e2fba8bd56e84ec114d95c2b81e0b6e442a1ad293cd93e"
    end
    on_intel do
      url "https://github.com/alloteyphil/wasitus/releases/download/v0.1.0/wasitus_0.1.0_darwin_amd64.tar.gz"
      sha256 "c75540fde1011c86a48ece41306079ebe94b6ee85de8f294850c1ca7dd21911d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alloteyphil/wasitus/releases/download/v0.1.0/wasitus_0.1.0_linux_arm64.tar.gz"
      sha256 "cb151e7fc6ff2011b8cf75e4c0e0d871e5dd2ce7f13c9d744e041057d2d7e08d"
    end
    on_intel do
      url "https://github.com/alloteyphil/wasitus/releases/download/v0.1.0/wasitus_0.1.0_linux_amd64.tar.gz"
      sha256 "c87d7d1a1b5f3b442f9e14016564afe2fb094359b283b9e3097c92be1de082f1"
    end
  end

  def install
    bin.install "wasitus"
  end

  test do
    assert_match "0.1.0", shell_output("#{bin}/wasitus version")
  end
end
