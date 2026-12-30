class Wyvec < Formula
  desc "Compiler for Wyve, a small language with performance contracts that are proven"
  homepage "https://github.com/wyve-lang/wyve"
  version "0.5.0"
  license "Apache-2.0" => { with: "LLVM-exception" }

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.5.0/wyvec-macos-arm64.tar.xz"
      sha256 "f8b58a1829afa9a93141552c5faab21cf978c78b1b157814f2c79b5d510c583a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.5.0/wyvec-linux-arm64.tar.xz"
      sha256 "8ae258b5abb02c5bdfc391d19400fb1a5ba0a279b437327d175b03f37eaf4be3"
    end
    on_intel do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.5.0/wyvec-linux-x86_64.tar.xz"
      sha256 "36db2dfbfb32c80a3da2418e913f97062db129b5e01c85f18bf13c421d2a867f"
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
