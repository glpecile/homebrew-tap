class Syncope < Formula
  desc "Find flicker in screen recordings"
  homepage "https://github.com/glpecile/syncope"
  url "https://github.com/glpecile/syncope/releases/download/v0.1.2/syncope-0.1.2-aarch64-apple-darwin.tar.gz"
  sha256 "48f50ad19a41d154921ee16e3a879f00ea0bf8966b5d36b0fd271e0f3c8e1b8b"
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
