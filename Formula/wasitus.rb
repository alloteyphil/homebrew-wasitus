class Wasitus < Formula
  desc "Was it us? Incident timeline and evidence-based verdict CLI"
  homepage "https://github.com/alloteyphil/wasitus"
  version "0.1.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/alloteyphil/wasitus/releases/download/v0.1.2/wasitus_0.1.2_darwin_arm64.tar.gz"
      sha256 "945ecb7b6ca78c3f9b2b20892c15251c43a9c1f296fba9b2580b1a2e6324fcfd"
    end
    on_intel do
      url "https://github.com/alloteyphil/wasitus/releases/download/v0.1.2/wasitus_0.1.2_darwin_amd64.tar.gz"
      sha256 "a4913b294893818f1f82e02bdcce7cb9ae73361ca6f7ee17a6804b51198b71c9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alloteyphil/wasitus/releases/download/v0.1.2/wasitus_0.1.2_linux_arm64.tar.gz"
      sha256 "094c54b1ad072fb9d6cc33268f474a98d697e123fdd8ce8b8f905561d09ab847"
    end
    on_intel do
      url "https://github.com/alloteyphil/wasitus/releases/download/v0.1.2/wasitus_0.1.2_linux_amd64.tar.gz"
      sha256 "e92fa20df25e1e21055c7aeb494f7dad6fac5c2b39b8da646f7e0dd73523d0dc"
    end
  end

  def install
    bin.install "wasitus"
  end

  test do
    assert_match "0.1.2", shell_output("#{bin}/wasitus version")
  end
end
