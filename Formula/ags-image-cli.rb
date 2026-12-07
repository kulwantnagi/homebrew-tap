class AgsImageCli < Formula
  desc "AGS Image CLI: GPT Image 2.6, Nano Banana 2.1 and free GPT Image 2 in the terminal"
  homepage "https://github.com/kulwantnagi/ags-image-cli"
  version "8.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kulwantnagi/ags-image-cli/releases/download/v8.0.0/ags-image-cli-darwin-arm64"
      sha256 "b3ae7ecdbeba57caab985c88651f5a3e5c6c2c2d229a03a50a9c55be7c5615ea"
    else
      url "https://github.com/kulwantnagi/ags-image-cli/releases/download/v8.0.0/ags-image-cli-darwin-x64"
      sha256 "2dfb8e65f2f2557419af362eec36723900d08771869c56f4291ee3410134de23"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/kulwantnagi/ags-image-cli/releases/download/v8.0.0/ags-image-cli-linux-arm64"
      sha256 "187d9fb0b2484c0bbb46e5ed55dd934d3d4c9b1c1c4b026e3bc1626caa926357"
    else
      url "https://github.com/kulwantnagi/ags-image-cli/releases/download/v8.0.0/ags-image-cli-linux-x64"
      sha256 "839464fe766c0bec21eb8db7af67724998d5b19405b916697a96ccf4ee773a7b"
    end
  end

  def install
    bin_name = OS.mac? ? (Hardware::CPU.arm? ? "ags-image-cli-darwin-arm64" : "ags-image-cli-darwin-x64")
                       : (Hardware::CPU.arm? ? "ags-image-cli-linux-arm64"  : "ags-image-cli-linux-x64")
    bin.install bin_name => "ags-image-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ags-image-cli --version")
  end
end
