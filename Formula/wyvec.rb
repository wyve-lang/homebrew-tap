class Wyvec < Formula
  desc "Compiler for Wyve, a small language with performance contracts that are proven"
  homepage "https://github.com/wyve-lang/wyve"
  version "0.4.0"
  license "Apache-2.0" => { with: "LLVM-exception" }

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.4.0/wyvec-macos-arm64.tar.xz"
      sha256 "d641d41144ea489951081f9538f81cea0f28f181c32a0902c1f049608986bde2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.4.0/wyvec-linux-arm64.tar.xz"
      sha256 "a8690bca31a6f386444769b36842c04abfd1e32a6d947f75f18fe5f3bf38b222"
    end
    on_intel do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.4.0/wyvec-linux-x86_64.tar.xz"
      sha256 "72a71e5137e8739bb06600c59f8acd3f031b08df1edf95da8b61ff5a891316e1"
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
