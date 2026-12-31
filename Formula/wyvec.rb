class Wyvec < Formula
  desc "Compiler for Wyve, a small language with Objective-C's syntax and no runtime"
  homepage "https://github.com/wyve-lang/wyve"
  version "0.7.0"
  license "Apache-2.0" => { with: "LLVM-exception" }

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.7.0/wyvec-macos-arm64.tar.xz"
      sha256 "dd1ccf7e88cee97c15954a0fc1e2ebabc9e9ce1c1a34b0297f598c52045dad3b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.7.0/wyvec-linux-arm64.tar.xz"
      sha256 "f54c0f62025788ad6fcbb94ebcd1b070a17654650c383a68460a799cba41639e"
    end
    on_intel do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.7.0/wyvec-linux-x86_64.tar.xz"
      sha256 "9991f905fdaf00b513a2905e70a76d0e648eb5b509b6a4c5a7560ea12125e469"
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
