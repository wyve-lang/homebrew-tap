class Wyvec < Formula
  desc "Compiler for Wyve, a small language with Objective-C's syntax and no runtime"
  homepage "https://github.com/wyve-lang/wyve"
  version "0.8.0"
  license "Apache-2.0" => { with: "LLVM-exception" }

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.8.0/wyvec-macos-arm64.tar.xz"
      sha256 "5a7ab8ef35c19b8617b681887990fef71bc1898d14153b78067dcedabc37653e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.8.0/wyvec-linux-arm64.tar.xz"
      sha256 "a3fa3b76755e22fcf8e4b10f1720e214472d5b3b3bf0925f4bfad5b7868eb8fd"
    end
    on_intel do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.8.0/wyvec-linux-x86_64.tar.xz"
      sha256 "cb2ebe7a0b91e0c7c6e06aa19bfff603008b658a2431de58df7a1eb41a97a588"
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
