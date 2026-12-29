class Wyvec < Formula
  desc "Compiler for Wyve, a small language with performance contracts that are proven"
  homepage "https://github.com/wyve-lang/wyve"
  version "0.3.0"
  license "Apache-2.0" => { with: "LLVM-exception" }

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.3.0/wyvec-macos-arm64.tar.xz"
      sha256 "f136604695ab9735de383cf9b8b18a61d9dbb8a2cc06f8dd50f9fe6388d07f96"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.3.0/wyvec-linux-arm64.tar.xz"
      sha256 "e16803a518682534846d120ef975707b2828075ebbf5c4b9bb7d2478ae1e8122"
    end
    on_intel do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.3.0/wyvec-linux-x86_64.tar.xz"
      sha256 "31fcc8cc4d2514820eb1c474703e3a78a29a07dc42eb83e0909c550c4f28fd57"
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
