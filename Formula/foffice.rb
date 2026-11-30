class Foffice < Formula
  desc "Lay out, render, edit, and compare DOCX documents with Microsoft Word's pagination"
  homepage "https://f-office.org"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/osolmaz/f-office/releases/download/v#{version}/foffice-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "86687a200c3754c6334e7a2ddf94e28083ebac7566369fe9c1ad4e7d9ac79deb"
    end
    on_intel do
      url "https://github.com/osolmaz/f-office/releases/download/v#{version}/foffice-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "2dbe8551905aedd38e41ede273c51fb287224f924c1ed696b50d33f1a1d0ecdb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/osolmaz/f-office/releases/download/v#{version}/foffice-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3ecc9db101f4c5846c9cde7b532a5331f7d710354c9524fc27bb1b74ce2a7012"
    end
    on_intel do
      url "https://github.com/osolmaz/f-office/releases/download/v#{version}/foffice-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2c302deb426349ec8d962ce63b8089c891a33693778b0d08c66dfd2369643582"
    end
  end

  def install
    bin.install "foffice"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/foffice --version")
  end
end
