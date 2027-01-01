class Oplusplus < Formula
  desc "Lua 5.5, 5.1 and LuaJIT compatible interpreter with a JIT compiler"
  homepage "https://oplusplus.org"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/oplusplus/oplusplus/releases/download/v0.8/opp-0.8-macos-arm64.tar.xz"
      sha256 "8928007fd67b87885221d78b1214dbde0cf125e7858c640f015bd9efda3f09ce"
    end
    on_intel do
      url "https://github.com/oplusplus/oplusplus/releases/download/v0.8/opp-0.8-macos-x86_64.tar.xz"
      sha256 "0672c1ba0605581a3d6fc928547fae30df0090d3578f987026c4a7861ef57136"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/oplusplus/oplusplus/releases/download/v0.8/opp-0.8-linux-arm64.tar.xz"
      sha256 "119bdf22651968785d83f1583accde41b72f66322465a33b2706c73343d4f536"
    end
    on_intel do
      url "https://github.com/oplusplus/oplusplus/releases/download/v0.8/opp-0.8-linux-x86_64.tar.xz"
      sha256 "9e1c9600aaca96268e7c797ea3ead36b7c4f7848d2c4c39c54f53d49ea5f4161"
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
