class Wyvec < Formula
  desc "Compiler for Wyve, a small language with performance contracts that are proven"
  homepage "https://github.com/wyve-lang/wyve"
  version "0.2.0"
  license "Apache-2.0" => { with: "LLVM-exception" }

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.2.0/wyvec-macos-arm64.tar.xz"
      sha256 "c1efab0eced3e80822c09e7fdc6a89e57cd1392d707c51bf6c419f1afb8a895c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.2.0/wyvec-linux-arm64.tar.xz"
      sha256 "97fbeeeb3eea13f5e4d28db619f84d2f53fa4f501584587d7ae7f4a02d4cc2fa"
    end
    on_intel do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.2.0/wyvec-linux-x86_64.tar.xz"
      sha256 "22787e25b94c5e93c22b74de73fae14550aec66549c070a6f4658e765d47b0d4"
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
      int main(void) { WYVLog(@"hello"); return 0; }
    WYV
    assert_match "define", shell_output("#{bin}/wyvec build hello.wyv")
  end
end
