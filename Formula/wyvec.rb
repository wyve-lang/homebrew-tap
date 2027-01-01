class Wyvec < Formula
  desc "Compiler for Wyve, a small language with Objective-C's syntax and no runtime"
  homepage "https://github.com/wyve-lang/wyve"
  version "0.9.1"
  license "Apache-2.0" => { with: "LLVM-exception" }

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.9.1/wyvec-macos-arm64.tar.xz"
      sha256 "dbb43b4892766b663642a3fb1738762326b47a38e6357129375ad618f8b9fa66"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.9.1/wyvec-linux-arm64.tar.xz"
      sha256 "fdaf7fec1cb70ef3c6889c43bc6dc1ff817dbf4689c476c7d9e551809de2490f"
    end
    on_intel do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.9.1/wyvec-linux-x86_64.tar.xz"
      sha256 "87d48469e95a8d25dc6de709ac019c5d3aa72a7284cec16f1e949ed08996f884"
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
