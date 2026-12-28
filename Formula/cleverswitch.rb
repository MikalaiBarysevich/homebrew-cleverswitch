class Cleverswitch < Formula
  include Language::Python::Virtualenv

  desc "Synchronize Logitech Easy-Switch host switching between keyboard and mouse"
  homepage "https://github.com/MikalaiBarysevich/CleverSwitch"
  url "https://github.com/MikalaiBarysevich/CleverSwitch/archive/refs/tags/v2.3.11.tar.gz"
  sha256 "42e4954208df2811a8f9c351baf151c02efba9c251f28c42993cb58ca1a920c9"
  license "GPL-3.0-or-later"

  depends_on "hidapi"
  depends_on :macos
  depends_on "python@3.13"
  resource "PyYAML" do
    url "https://files.pythonhosted.org/packages/05/8e/961c0007c59b8dd7729d542c61a4d537767a59645b82a0b521206e1e25c2/pyyaml-6.0.3.tar.gz"
    sha256 "d76623373421df22fb4cf8817020cbb7ef15c725b9d5e45f17e189bfc384190f"
  end

  resource "bleak" do
    url "https://files.pythonhosted.org/packages/4d/f4/25642dbebe4d7aff3b36f95eae40c46a31f40b0f30f8c87b057456534ae3/bleak-3.1.0-py3-none-any.whl"
    sha256 "3cb08e03039f6e477c276252540416b287d4e3de63a86732780ff93a2f6e73ef"
  end

  resource "pyobjc-core" do
    url "https://files.pythonhosted.org/packages/b4/b1/729f7458a63758bd21716648a8abcd9a0c8f2d2e9897763c8a1a1c7fd31b/pyobjc_core-12.2.1.tar.gz"
    sha256 "7a7b9b018402342cf32bf1956366896350fbe5c0478cb3ef59778f77abed7f07"
  end

  resource "pyobjc-framework-Cocoa" do
    url "https://files.pythonhosted.org/packages/51/34/fbe38a204643aa4e1b91391cdce07a34da565a69171ebcad08de7438a556/pyobjc_framework_cocoa-12.2.1.tar.gz"
    sha256 "b94b37fe5730e5ae1fb0052912cd174e6ec329b0bfba4a012ae5db1014b5864b"
  end

  resource "pyobjc-framework-CoreBluetooth" do
    url "https://files.pythonhosted.org/packages/d4/91/c76f3c5e8e80c7047e43c4c05b3e6fda9a7cefad5aae85487007674c966c/pyobjc_framework_corebluetooth-12.2.1.tar.gz"
    sha256 "7dbb285295097205bebbcb11f55161e5faa02111108fb7b17536176e31971eb0"
  end

  resource "pyobjc-framework-libdispatch" do
    url "https://files.pythonhosted.org/packages/d9/3f/561653aff3f19873457c95c053f0298da517be89fdfc0ec35115ed5b7030/pyobjc_framework_libdispatch-12.2.1.tar.gz"
    sha256 "0d24eda41c6c258135077f60d410e704bc7b5a67adcb2ca463918896c7363795"
  end

  def install
    ENV["SETUPTOOLS_SCM_PRETEND_VERSION_FOR_CLEVERSWITCH"] = version.to_s
    virtualenv_install_with_resources
  end

  service do
    run [opt_bin/"cleverswitch"]
    keep_alive true
    log_path var/"log/cleverswitch.log"
    error_log_path var/"log/cleverswitch.log"
  end

  test do
    assert_match "cleverswitch", shell_output("#{bin}/cleverswitch --help 2>&1", 2)
  end
end
