# A control plane for multi-repo workspaces.
#
# Checksums come from the checksums.txt published with each release. Bump the
# version and all four digests together; a partial bump installs one platform
# from a release the others are not from.
class Vat < Formula
  desc "Control plane for multi-repo workspaces, with a knowledge layer that expires"
  homepage "https://github.com/takealook97/vat"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/takealook97/vat/releases/download/v0.9.0/vat_darwin_arm64.tar.gz"
      sha256 "89770e092da9bd50fc7444e9ebce3e4653af94ca11f994adad27d9c2f8f276b2"
    end
    on_intel do
      url "https://github.com/takealook97/vat/releases/download/v0.9.0/vat_darwin_amd64.tar.gz"
      sha256 "6a8dfa294ca069e289049328aed29e0f96ba8296449cfee5188aa2a04a8ca944"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/takealook97/vat/releases/download/v0.9.0/vat_linux_arm64.tar.gz"
      sha256 "a8bfd90300461ba82a744ef2e7d86809c2b854f23af52618a5cd70fdfb08ed54"
    end
    on_intel do
      url "https://github.com/takealook97/vat/releases/download/v0.9.0/vat_linux_amd64.tar.gz"
      sha256 "10bf0ae399d0c815ade7fa83e96f3cf65122f8b7aba82cfa7422b416c9ac87a4"
    end
  end

  def install
    bin.install "vat"
    bash_completion.install "completions/vat.bash" => "vat"
    zsh_completion.install "completions/_vat"
    fish_completion.install "completions/vat.fish"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vat version")

    # `init` is the one command that writes, so the test exercises a real
    # workspace rather than only checking that the binary runs.
    (testpath/"payments").mkpath
    system "git", "-C", testpath/"payments", "init", "--quiet"
    system bin/"vat", "init", "--name", "acme", "--adopt"
    assert_path_exists testpath/"vat.yaml"
    assert_match "acme", (testpath/"vat.yaml").read
  end
end
