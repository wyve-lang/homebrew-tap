class Wyvec < Formula
  desc "Compiler for Wyve, a small language with Objective-C's syntax and no runtime"
  homepage "https://github.com/wyve-lang/wyve"
  version "0.8.1"
  license "Apache-2.0" => { with: "LLVM-exception" }

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.8.1/wyvec-macos-arm64.tar.xz"
      sha256 "5036ba8bcc3fd273f70c103feec51689810eba839f4c8504221b2e343d03fb68"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.8.1/wyvec-linux-arm64.tar.xz"
      sha256 "78f27c15ee944452027b940060da42077f918c9692ea527434238e8c0e1a15d4"
    end
    on_intel do
      url "https://github.com/wyve-lang/wyve/releases/download/v0.8.1/wyvec-linux-x86_64.tar.xz"
      sha256 "177871b0eee13188a94e3fff0df14eb402166af7629bec22e6bb364d608e1c98"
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
