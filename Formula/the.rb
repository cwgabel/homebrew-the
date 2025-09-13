class The < Formula
  desc "The Hessling Editor (ISPF-style text editor)"
  homepage "https://hessling-editor.sourceforge.net/"
  url 
"https://downloads.sourceforge.net/project/hessling-editor/the/3.3/THE-3.3.tar.gz"
  sha256 
"cf2d6dd1b1b5d7c16b8ebffdee53e5b86e69a3a4d3c4084c0b482622a97f6d3f"
  license "GPL-2.0-or-later"

  depends_on "pcre"
  depends_on "ncurses"

  def install
    system "./configure", "--prefix=#{prefix}", "--with-ncurses"
    system "make", "install"
  end

  test do
    system "#{bin}/the", "--version"
  end
end

