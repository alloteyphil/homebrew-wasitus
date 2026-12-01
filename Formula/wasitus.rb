class Wasitus < Formula
  desc "Was it us? Incident timeline and evidence-based verdict CLI"
  homepage "https://github.com/alloteyphil/wasitus"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/alloteyphil/wasitus/releases/download/v0.1.1/wasitus_0.1.1_darwin_arm64.tar.gz"
      sha256 "69267f12d4cc559e558c1f4513c145528e5e9e7d6b34de2e85ad0d4af084e44a"
    end
    on_intel do
      url "https://github.com/alloteyphil/wasitus/releases/download/v0.1.1/wasitus_0.1.1_darwin_amd64.tar.gz"
      sha256 "5ea6a800992946239d38ee303c30e18a7994f0f1df343b3217e8665f1da4c96f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alloteyphil/wasitus/releases/download/v0.1.1/wasitus_0.1.1_linux_arm64.tar.gz"
      sha256 "5157fce033d559e89069a5cdb7a1dbb4cf8c6236d18f96f62e755dd8be01b891"
    end
    on_intel do
      url "https://github.com/alloteyphil/wasitus/releases/download/v0.1.1/wasitus_0.1.1_linux_amd64.tar.gz"
      sha256 "a9e079b75026498786a756c201c7d9b8cc71c8874e218bb19d9ba0afa27f8d39"
    end
  end

  def install
    bin.install "wasitus"
  end

  test do
    assert_match "0.1.1", shell_output("#{bin}/wasitus version")
  end
end
