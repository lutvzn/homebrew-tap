class Oplusplus < Formula
  desc "Lua 5.5, 5.1 and LuaJIT compatible interpreter with a JIT compiler"
  homepage "https://oplusplus.org"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/lutvzn/oplusplus/releases/download/v0.7/opp-0.7-macos-arm64.tar.xz"
      sha256 "bcfefc707bfa7ca00b406592ff1535728251388dff623eb0900f6267dc2bb6d7"
    end
    on_intel do
      url "https://github.com/lutvzn/oplusplus/releases/download/v0.7/opp-0.7-macos-x86_64.tar.xz"
      sha256 "7fb0dd8142c5ec4a56e1c4217ef997fcbc02447438edfb717805f3fc35c41c99"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lutvzn/oplusplus/releases/download/v0.7/opp-0.7-linux-arm64.tar.xz"
      sha256 "fda58bf02749408d769e2192f3d27c33b5151332ea844cfbe0053ab82625422d"
    end
    on_intel do
      url "https://github.com/lutvzn/oplusplus/releases/download/v0.7/opp-0.7-linux-x86_64.tar.xz"
      sha256 "ab241a3ee486f8724ba3750016d56c9ac7b2836540298ef7dac546122f9fb641"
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
