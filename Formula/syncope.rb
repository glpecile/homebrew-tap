class Syncope < Formula
  desc "Find flicker in screen recordings"
  homepage "https://github.com/glpecile/syncope"
  url "https://github.com/glpecile/syncope/releases/download/v0.1.1/syncope-0.1.1-aarch64-apple-darwin.tar.gz"
  sha256 "82050ccd4296f04bd5bbd8c830e0c03d99a613ef6f06a03707edcafbd1e6ab01"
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
