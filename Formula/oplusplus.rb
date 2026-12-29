class Oplusplus < Formula
  desc "Lua 5.5, 5.1 and LuaJIT compatible interpreter with a JIT compiler"
  homepage "https://oplusplus.org"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/lutvzn/oplusplus/releases/download/v0.6.2/opp-0.6.2-macos-arm64.tar.xz"
      sha256 "15c64a057e81d6bbbb7ee74fd110d787d2aef7eeb96ba95eaab5df14608089bb"
    end
    on_intel do
      url "https://github.com/lutvzn/oplusplus/releases/download/v0.6.2/opp-0.6.2-macos-x86_64.tar.xz"
      sha256 "48e456346a6a4e389d24037107e9982c3912b2e560efe14bd4148d7e3251de37"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lutvzn/oplusplus/releases/download/v0.6.2/opp-0.6.2-linux-arm64.tar.xz"
      sha256 "6b0e7724abca0372584577077571dc56fa0e27de8db9024162df5265065d5d55"
    end
    on_intel do
      url "https://github.com/lutvzn/oplusplus/releases/download/v0.6.2/opp-0.6.2-linux-x86_64.tar.xz"
      sha256 "e775a7a8a3f4bab06ada6aa0128a9471cad48551a244e42c5673b2a490ce6418"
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
