class Wyvec < Formula
  desc "Compiler for Wyve, a small language with Objective-C's syntax and no runtime"
  homepage "https://github.com/wyve-lang/wyve"
  version "0.6.1"
  license "Apache-2.0" => { with: "LLVM-exception" }

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.6.1/wyvec-macos-arm64.tar.xz"
      sha256 "7aaa9efbe9c81dd67dfd375fa92e0347d68803d8fccb306c3e02ced3fe9d55fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.6.1/wyvec-linux-arm64.tar.xz"
      sha256 "777e63f3e6230428a92750b07a9cf16d8e2420488588bb77ed38111690701bb4"
    end
    on_intel do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.6.1/wyvec-linux-x86_64.tar.xz"
      sha256 "810febfa52d64a2a97a8863bca02ee6956ee23dec5d2014e64d8dda421a5c56d"
    end
  end

  def install
    bin.install "wyvec"
    pkgshare.install "licenses"
  end

  def caveats
    <<~EOS
      wyvec compiles with the system's clang: 18 or later, or Apple's 17.
      If yours has another name, set WYVE_CLANG to it.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wyvec --version")
    (testpath/"hello.wyv").write <<~WYV
      int main(void) { Log(@"hello"); return 0; }
    WYV
    assert_match "define", shell_output("#{bin}/wyvec build hello.wyv")
  end
end
