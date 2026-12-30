class Wyvec < Formula
  desc "Compiler for Wyve, a small language with performance contracts that are proven"
  homepage "https://github.com/wyve-lang/wyve"
  version "0.5.1"
  license "Apache-2.0" => { with: "LLVM-exception" }

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.5.1/wyvec-macos-arm64.tar.xz"
      sha256 "fd969125761b3696f528585982563aeeb59b1944132a6d310eb5fb17d9216eda"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.5.1/wyvec-linux-arm64.tar.xz"
      sha256 "2afc9e83bd7d3431e858b4712de2f1624093777e36a40187400e4cc1bfc7bf3b"
    end
    on_intel do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.5.1/wyvec-linux-x86_64.tar.xz"
      sha256 "2feb6c4b891f3a9e4515a90bfbe16cad2fb08c617b204a1c12bd36aeea3f3806"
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
