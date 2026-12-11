class Phonedrop < Formula
  include Language::Python::Virtualenv

  desc "AirDrop-style file and clipboard sharing between a Mac and any phone over Wi-Fi"
  homepage "https://github.com/Ayush-Mittal10/phonedrop"
  url "https://files.pythonhosted.org/packages/d2/e1/52870fd21530e50abd1531487f7088c695a02c2b4f4ccb5ce4db0a38884b/phonedrop-1.0.1.tar.gz"
  sha256 "d31e4a8dbd4dff0a72ff8ef8b23b84c4862b17a04bd3c4302178cbce7b64f247"
  license "MIT"

  depends_on :macos
  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/phonedrop --version")
  end
end
