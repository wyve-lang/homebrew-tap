class Wyvec < Formula
  desc "Compiler for Wyve, a small language with Objective-C's syntax and no runtime"
  homepage "https://github.com/wyve-lang/wyve"
  version "0.9.3"
  license "Apache-2.0" => { with: "LLVM-exception" }

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.9.3/wyvec-macos-arm64.tar.xz"
      sha256 "7f1fceb555d4dca033f3175c34c0c18a1c19fa998499f93acc79e73637736b35"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.9.3/wyvec-linux-arm64.tar.xz"
      sha256 "6cc6adb9c946320e289fcd9dadf47363a73a0e02aaa33abedf6fdc41dca165da"
    end
    on_intel do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.9.3/wyvec-linux-x86_64.tar.xz"
      sha256 "4b7904f7a5ddf5f315d3f6897406465dd20fbba310d625f3e90b0d7bce9db9a6"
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
