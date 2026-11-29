class Foffice < Formula
  desc "Lay out, render, edit, and compare DOCX documents with Microsoft Word's pagination"
  homepage "https://f-office.org"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/osolmaz/f-office/releases/download/v#{version}/foffice-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "8e6081034448cbbd53f33787c34f13e5e0cf9248124218c363df152316fa2e13"
    end
    on_intel do
      url "https://github.com/osolmaz/f-office/releases/download/v#{version}/foffice-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "9d7f4d0e351c51ad90210f3d973d504971128cb7cd6e214c072be0808fcf6bf8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/osolmaz/f-office/releases/download/v#{version}/foffice-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1d55d30ceb7ae934d1a7fd87d1b826092c87e3900c8e540445fdbc82166f4d73"
    end
    on_intel do
      url "https://github.com/osolmaz/f-office/releases/download/v#{version}/foffice-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "098cd7b7510b5e096d590ea1ddd17331f1f17545444f0c4a763cb2da39cb5ffa"
    end
  end

  def install
    bin.install "foffice"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/foffice --version")
  end
end
