class Oplusplus < Formula
  desc "Lua 5.5, 5.1 and LuaJIT compatible interpreter with a JIT compiler"
  homepage "https://oplusplus.org"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/lutvzn/oplusplus/releases/download/v0.6/opp-0.6-macos-arm64.tar.xz"
      sha256 "fe1d60f5a3c53213ae8dd710f09904bb7c283133bf7319a8e9ff43318e22b945"
    end
    on_intel do
      url "https://github.com/lutvzn/oplusplus/releases/download/v0.6/opp-0.6-macos-x86_64.tar.xz"
      sha256 "8bae8b125023420a50f48b44a8e793a174352ffbfc42965cb5d587ef01e7e3ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lutvzn/oplusplus/releases/download/v0.6/opp-0.6-linux-arm64.tar.xz"
      sha256 "7a12877b1d7d6015bb5e3a90755860a265ed1ca0827a225afb7742605644438b"
    end
    on_intel do
      url "https://github.com/lutvzn/oplusplus/releases/download/v0.6/opp-0.6-linux-x86_64.tar.xz"
      sha256 "6d9b12e8dee7b84773ca737bf855aaea1cf912a8195d201c7ac70bc2977b2afb"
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
