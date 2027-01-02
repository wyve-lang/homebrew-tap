class Wyvec < Formula
  desc "Compiler for Wyve, a small language with Objective-C's syntax and no runtime"
  homepage "https://github.com/wyve-lang/wyve"
  version "0.9.5"
  license "Apache-2.0" => { with: "LLVM-exception" }

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.9.5/wyvec-macos-arm64.tar.xz"
      sha256 "487c4bdab85d1060f08b28f302937d8d86976e66f60f6c6a28eb8b7ca1ef3f93"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.9.5/wyvec-linux-arm64.tar.xz"
      sha256 "264ce1febd876271129459134ebe77c799bc27c7d2681b581a176debea23b790"
    end
    on_intel do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.9.5/wyvec-linux-x86_64.tar.xz"
      sha256 "2031ec366f5b7ebd626142298ab220ab88410f73b6963e310b5b168bb6acd90e"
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
