class Archivepeek < Formula
  desc "Quick Look extension that previews the contents of archives"
  homepage "https://github.com/yhs0602/ArchivePeek"
  url "https://github.com/yhs0602/ArchivePeek/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "ccf577e00dbfb65926a2d262ed866b6d9ddea1fd63b3dbc2b468c9d6df8a6665"
  license "MIT"

  depends_on "lz4" => :build
  depends_on "zstd" => :build
  depends_on macos: :tahoe

  def install
    ENV["SIGN_IDENTITY"] = "-"
    system "./build.sh"
    prefix.install "build/ArchivePeek.app"
    bin.install "register.sh" => "archivepeek-register"
    inreplace bin/"archivepeek-register", "~/Applications/ArchivePeek.app", opt_prefix/"ArchivePeek.app"
  end

  def caveats
    <<~EOS
      Turn on the Quick Look extension (run again after each upgrade):
        archivepeek-register
    EOS
  end

  test do
    (testpath/"hello.txt").write "hello"
    system "/usr/bin/zip", "-q", "test.zip", "hello.txt"
    output = shell_output("#{prefix}/ArchivePeek.app/Contents/MacOS/ArchivePeek --dump test.zip")
    assert_match "hello.txt", output
  end
end
