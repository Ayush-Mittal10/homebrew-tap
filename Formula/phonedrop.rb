class Phonedrop < Formula
  include Language::Python::Virtualenv

  desc "AirDrop-style file and clipboard sharing between a Mac and any phone over Wi-Fi"
  homepage "https://github.com/Ayush-Mittal10/phonedrop"
  url "https://files.pythonhosted.org/packages/bb/81/852bdc677c6cf1fabde4e9516f73782b6ec34fc4cc9d5ff0b8cd66573363/phonedrop-1.0.0.tar.gz"
  sha256 "ebaab8f9eff70a4aeb9def079cf6f12843a5f6243f1e10a53acc3a9f8b8e1676"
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
