class AiCommit < Formula
  desc "Generate AI-powered git commit messages using Apple Intelligence"
  homepage "https://github.com/ds-roshan/ai-commit"
  url "https://github.com/ds-roshan/ai-commit/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "0f209c4505fce5526ef7ad7b8027b8adbea497e424a6107e80043d00ea3b0993"
  license "MIT"

  depends_on xcode: ["16.0", :build]
  depends_on macos: :sequoia

  def install
    system "swift", "build", "-c", "release", "--disable-sandbox"
    bin.install ".build/release/ai-commit"
  end

  test do
    assert_match "ai-commit", shell_output("#{bin}/ai-commit --help")
  end
end
