class Wyvec < Formula
  desc "Compiler for Wyve, a small language with Objective-C's syntax and no runtime"
  homepage "https://github.com/wyve-lang/wyve"
  version "0.9.4"
  license "Apache-2.0" => { with: "LLVM-exception" }

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.9.4/wyvec-macos-arm64.tar.xz"
      sha256 "f69c0774394d593ded450bcabaf7b6348a3f57319ca7b4089299c344ffd91f2b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.9.4/wyvec-linux-arm64.tar.xz"
      sha256 "b3faf2193d0058929b208dede21e78f0f9cbfaf543b6f866edac693a428e2fb9"
    end
    on_intel do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.9.4/wyvec-linux-x86_64.tar.xz"
      sha256 "e29e1a1714f759ea57e3666ef77155bee15e842d9e3b9d4ddc4c3c9b5705545e"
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
