class Viewfindrr < Formula
  include Language::Python::Virtualenv

  desc "Monitor and control Sony cameras with a local Qt desktop app"
  homepage "https://github.com/VariableThe/viewfindrr"
  url "https://github.com/VariableThe/viewfindrr/releases/download/v0.2.4/viewfindrr-0.2.4.tar.gz"
  sha256 "9c607597eb39738796afd4592533d2a73ccfe293ec965919c62babb49df0e2d8"
  license "MIT"

  deny_network_access!

  depends_on arch: :arm64
  depends_on macos: :sequoia
  depends_on "python@3.12"

  resource "cffi" do
    url "https://files.pythonhosted.org/packages/54/7d/16e5a096677b5e313ca80cd5e5170efa3ea44624a82bb111925522da64b1/cffi-2.1.1-cp312-cp312-macosx_11_0_arm64.whl"
    sha256 "f81b3b8f3d4e343550fa4baa0e479bba9f2d29ce9c2e9b51d1ce1718d7442fcf"
  end

  resource "cryptography" do
    url "https://files.pythonhosted.org/packages/49/7f/8e4e67c45d820ac683a7c99e0542f2f2a30cc7431f1233bda41669edbd29/cryptography-51.0.1-cp311-abi3-macosx_11_0_arm64.whl"
    sha256 "bd30acaa76c9f3a0037cb2a9250558bf207b98b9fc97dc1322654986f8a789c2"
  end

  resource "gphoto2" do
    url "https://files.pythonhosted.org/packages/a0/cc/47f1b92458825ad530c61884294034a4ac52379227657a6414d675a58b93/gphoto2-2.6.4-cp312-cp312-macosx_14_0_arm64.whl"
    sha256 "74e223c018589f5f14f3da588e9046d8583099d591d49040f9ac60266b6c26ed"
  end

  resource "numpy" do
    url "https://files.pythonhosted.org/packages/8a/92/6de34324a266b73c04ba977db5864b9016500076b26f09078a565f527d34/numpy-2.5.5-cp312-cp312-macosx_14_0_arm64.whl"
    sha256 "a3856a97e48ed8371c680fb04120b99fbcc29f2076ebe6dc3deb34f77947c5ca"
  end

  resource "opencv-python" do
    url "https://files.pythonhosted.org/packages/54/9e/cf62919a706d3288f1a5d9158d5614f1c44e0c3ee978cc769f942a22a232/opencv_python-5.1.0.95-cp37-abi3-macosx_15_0_arm64.whl"
    sha256 "0b62fb3c71086ea96369e0f47e3b11949345b2f301b88dff97c92c5118176d7b"
  end

  resource "packaging" do
    url "https://files.pythonhosted.org/packages/ba/7b/5504f91c9c2733f693d7759e50ede5d27119d4da7e5836c46d3b5ff81d56/packaging-26.4-py3-none-any.whl"
    sha256 "81383611a09c1bc0b08b76e0fd5829d7c6824c65b27a6aee339da133f4233ea2"
  end

  resource "pycparser" do
    url "https://files.pythonhosted.org/packages/b6/ae/315bbeee126a769cbde43cf4908acb4b40408d8bf8bbf334dd7368d8dadf/pycparser-3.12-py3-none-any.whl"
    sha256 "a076f3f489b39b43ed13563a1dafe42447445bec2e294154ec5c57fcdda4c85e"
  end

  resource "pyside6-essentials" do
    url "https://files.pythonhosted.org/packages/5b/3e/1ed44e5d0a6eb2b075b18cd66095f735989310d4c566909c3a5f8b5a2f82/pyside6_essentials-6.12.1-cp310-abi3-macosx_14_0_universal2.whl"
    sha256 "57145211a3d42fef0e03053e2e95558e9f46e719a7144533b04d50820666c66c"
  end

  resource "pyvirtualcam" do
    url "https://files.pythonhosted.org/packages/5f/e4/eb4df4918db020f6716d33d6795b783d902faec94e456cf12f87ab805a34/pyvirtualcam-0.15.0-cp312-cp312-macosx_11_0_arm64.whl"
    sha256 "ca94ee514dbe9014766cc7bb442bc2c0521770cb1cb3220300f5cc017e4f14e2"
  end

  resource "qrcode" do
    url "https://files.pythonhosted.org/packages/dd/b8/d2d6d731733f51684bbf76bf34dab3b70a9148e8f2cef2bb544fccec681a/qrcode-8.2-py3-none-any.whl"
    sha256 "16e64e0716c14960108e85d853062c9e8bba5ca8252c0b4d0231b9df4060ff4f"
  end

  resource "qtawesome" do
    url "https://files.pythonhosted.org/packages/25/b1/da1d826ccc9258674b26dd0abcbbb1c55cab06e7fbf2697518b67edc79fc/qtawesome-1.4.2-py3-none-any.whl"
    sha256 "dbf08524428fa2df73918ce362153254cd44f089380576d84bfaad8f40eece45"
  end

  resource "qtpy" do
    url "https://files.pythonhosted.org/packages/69/76/37c0ccd5ab968a6a438f9c623aeecc84c202ab2fabc6a8fd927580c15b5a/QtPy-2.4.3-py3-none-any.whl"
    sha256 "72095afe13673e017946cc258b8d5da43314197b741ed2890e563cf384b51aa1"
  end

  resource "shiboken6" do
    url "https://files.pythonhosted.org/packages/d2/b6/f9ae48ca4831a5c22527453da80348537ef86b418dd6febac4e29d0a317d/shiboken6-6.12.1-cp310-abi3-macosx_14_0_universal2.whl"
    sha256 "65674daaf4722d392c7d01859bf26a38e878a7a7d9d49ae2a8eba49ff70df084"
  end

  def install
    venv = virtualenv_create(libexec, "python3.12", system_site_packages: false)
    wheelhouse = buildpath/"wheelhouse"
    wheelhouse.mkpath
    resources.each do |wheel|
      # Preserve the PyPI wheel filename; Homebrew prepends a cache key.
      cp wheel.cached_download, wheelhouse/File.basename(wheel.url)
    end

    pip = ["python3.12", "-m", "pip", "--isolated", "--disable-pip-version-check", "--python=#{libexec}/bin/python"]
    system(*pip, "install", "--no-index", "--no-cache-dir", "--only-binary=:all:", "--require-hashes",
           "--find-links=#{wheelhouse}", "-r", "packaging/macos/requirements.txt")
    system(*pip, "check")

    # The app is pure Python. Install the source package and its assets verbatim;
    # there is no build backend, compiler or second online dependency resolver.
    venv.site_packages.install "monitor_desktop"
    (bin/"viewfindrr").write <<~SH
      #!/bin/sh
      export VIEWFINDRR_PACKAGE_MANAGER=homebrew
      exec "#{libexec}/bin/python" -I -m monitor_desktop.app "$@"
    SH
  end

  test do
    assert_equal "viewfindrr #{version}", shell_output("#{bin}/viewfindrr --version").strip
    assert_match "viewfindrr #{version} smoke passed", shell_output("#{bin}/viewfindrr --smoke-test")
  end
end
