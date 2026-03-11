class ClaudeReview < Formula
  desc "Multi-agent AI code review CLI powered by Claude"
  homepage "https://github.com/critbot/claude-review"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/critbot/claude-review/releases/download/v#{version}/claude-review-darwin-arm64.tar.gz"
      sha256 "921b38079c0ca26f622478ce9e31a7e5dabbda67f70fbc96dc0ccc974c982692"
    end
    on_intel do
      url "https://github.com/critbot/claude-review/releases/download/v#{version}/claude-review-darwin-amd64.tar.gz"
      sha256 "82b3b437dbef6370cb8c4394868e544e0b9d65ee162efd02e441113b9d1fb687"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/critbot/claude-review/releases/download/v#{version}/claude-review-linux-arm64.tar.gz"
      sha256 "ca8797a31ff89f1254000c7e8918a37922e92f1122f7f5792f791206006a5376"
    end
    on_intel do
      url "https://github.com/critbot/claude-review/releases/download/v#{version}/claude-review-linux-amd64.tar.gz"
      sha256 "26ae05fb858ac3f75cc2f8ea747bb99f0aca205ec14d02b994101fb71b037949"
    end
  end

  def install
    bin.install "claude-review"
  end

  def caveats
    <<~EOS
      Set your Anthropic API key before use:
        export ANTHROPIC_API_KEY=sk-ant-...

      Quick start:
        git add .
        claude-review
    EOS
  end

  test do
    assert_match "claude-review", shell_output("#{bin}/claude-review --version")
  end
end
