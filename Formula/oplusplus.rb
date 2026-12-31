class Oplusplus < Formula
  desc "Lua 5.5, 5.1 and LuaJIT compatible interpreter with a JIT compiler"
  homepage "https://oplusplus.org"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/oplusplus/oplusplus/releases/download/v0.7.1/opp-0.7.1-macos-arm64.tar.xz"
      sha256 "28fc9d8d8010e7fa51d9710ff573a2677ac947ee64e37c0867d3e8e3903fda2b"
    end
    on_intel do
      url "https://github.com/oplusplus/oplusplus/releases/download/v0.7.1/opp-0.7.1-macos-x86_64.tar.xz"
      sha256 "9c2ae77561e18ab32863e91c4c1685d55bacf5f0077515781f645ed35ab1ed92"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/oplusplus/oplusplus/releases/download/v0.7.1/opp-0.7.1-linux-arm64.tar.xz"
      sha256 "f2e122336516daa0290c1488763bcb7b16b236e7daec7fad6d6a95248daef886"
    end
    on_intel do
      url "https://github.com/oplusplus/oplusplus/releases/download/v0.7.1/opp-0.7.1-linux-x86_64.tar.xz"
      sha256 "c425769f6f876d106e3ca016b426a5c21b80e0454c5020d455e10b925a5cbf8f"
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
