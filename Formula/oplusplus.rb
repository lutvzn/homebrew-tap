class Oplusplus < Formula
  desc "Lua 5.5, 5.1 and LuaJIT compatible interpreter with a JIT compiler"
  homepage "https://oplusplus.org"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/lutvzn/oplusplus/releases/download/v0.6.1/opp-0.6.1-macos-arm64.tar.xz"
      sha256 "648df150bc8b96e9010b0c47810b866c7f1f0410c15bc41d5e5c6e6ef89f6cd4"
    end
    on_intel do
      url "https://github.com/lutvzn/oplusplus/releases/download/v0.6.1/opp-0.6.1-macos-x86_64.tar.xz"
      sha256 "3df1bb5b4c3bca9e6aaaea40f5d35df639a0e930aeebda08bad00b75d3d4251f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lutvzn/oplusplus/releases/download/v0.6.1/opp-0.6.1-linux-arm64.tar.xz"
      sha256 "c6a131c2ed1d6f3bc3cf4092e3bd4da42b0fa13bfd3d94ce40be5739af8437e9"
    end
    on_intel do
      url "https://github.com/lutvzn/oplusplus/releases/download/v0.6.1/opp-0.6.1-linux-x86_64.tar.xz"
      sha256 "faf9f9d81ed3df27ee930a51b41ba7f3a8c6194b0051d8f4d2772f8f0ce135fa"
    end
  end

  def install
    bin.install "opp"
    # In a folder of its own, as Homebrew's Lua has a lua.h too.
    (include/"opp").install Dir["include/*.h"]
    prefix.install "licenses", "LICENSE-fpfmt"
    return unless OS.linux?

    lib.install "libopp.so"
    (include/"opp").install "opp.h"
  end

  test do
    assert_match "O++ #{version},", shell_output("#{bin}/opp -v")
    assert_equal "500000500000", shell_output("#{bin}/opp -e 's = 0 for i = 1, 1000000 do s = s + i end io.write(s)'")
  end
end
