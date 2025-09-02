class Icalbuddy < Formula
  desc "Get events and tasks from the macOS calendar database"
  homepage "http://hasseg.org/icalBuddy"
  url "https://github.com/ali-rantakari/icalBuddy/archive/v2.0.0.tar.gz"
  sha256 "SHA256_HASH_HERE"  # Replace with actual SHA256 of release tarball
  license "MIT"

  depends_on :macos => :catalina  # macOS 10.15+
  depends_on :xcode => :build

  def install
    system "make"
    bin.install "icalBuddy"
  end

  def caveats
    <<~EOS
      icalBuddy 2.0.0 requires calendar access permission.
      On first run, grant permission in:
      System Preferences > Security & Privacy > Privacy > Calendars
      
      This version requires macOS 10.15 (Catalina) or later.
    EOS
  end

  test do
    system "#{bin}/icalBuddy", "--version"
  end
end
