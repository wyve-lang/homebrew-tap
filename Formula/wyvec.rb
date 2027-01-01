class Wyvec < Formula
  desc "Compiler for Wyve, a small language with Objective-C's syntax and no runtime"
  homepage "https://github.com/wyve-lang/wyve"
  version "0.9.0"
  license "Apache-2.0" => { with: "LLVM-exception" }

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.9.0/wyvec-macos-arm64.tar.xz"
      sha256 "3563749b8045642b2c8083e0060684dcaf46a1ae0b74434ad2147f9a0cb4416a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.9.0/wyvec-linux-arm64.tar.xz"
      sha256 "9e01577b54e0c21650676feeb27b4753f8fed14b48b37d7a0f8bafe8ab75b95d"
    end
    on_intel do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.9.0/wyvec-linux-x86_64.tar.xz"
      sha256 "635026f19030bbd24c699946568470b79b18f5317414e2d6a73c3101c56f2ef6"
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
