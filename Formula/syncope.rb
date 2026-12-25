class Syncope < Formula
  desc "Find flicker in screen recordings"
  homepage "https://github.com/glpecile/syncope"
  url "https://github.com/glpecile/syncope/releases/download/v0.1.0/syncope-0.1.0-aarch64-apple-darwin.tar.gz"
  sha256 "13d699b5fefb6ca832bf946732fd83d353cd9225bc9f31b16cb5ef759eaa828d"
  license "MIT"

  depends_on arch: :arm64
  depends_on "ffmpeg"
  depends_on macos: :sequoia

  def install
    bin.install "bin/syncope"
  end

  test do
    system formula_opt_bin("ffmpeg")/"ffmpeg", "-v", "error", "-f", "lavfi", "-i",
           "color=white:s=320x240:r=60:d=1,drawbox=80:80:80:80:black:t=fill:enable='eq(n,30)'",
           "-pix_fmt", "yuv420p", "clip.mp4"
    assert_match "1 findings", shell_output("#{bin}/syncope clip.mp4 --out shots", 1)
    assert_path_exists testpath/"shots/flash-1.png"
  end
end
