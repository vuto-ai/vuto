class Vuto < Formula
  desc "Uncensored multimodal coding and reasoning AI CLI with 524K context and MCP"
  homepage "https://vuto.ai/developers"
  version "2.0.39"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://downloads.vuto.ai/downloads/20261205-cli-2.0.39/vuto-darwin-arm64.tar.gz"
      sha256 "a0c14948175a63312afa08cb7b936d0e7936d725b1b71f6213867f2f212d7049"
    end
  end

  on_linux do
    on_intel do
      url "https://downloads.vuto.ai/downloads/20261205-cli-2.0.39/vuto-linux-x64.tar.gz"
      sha256 "02cd0791147b5a7e359f6c4b9023842940642cef1e077e5743bf6d7fb1901a04"
    end
    on_arm do
      url "https://downloads.vuto.ai/downloads/20261205-cli-2.0.39/vuto-linux-arm64.tar.gz"
      sha256 "95f6725185ba6eb22686e9afe09dca8a43d26113bfdac21ffabfebfe241030ca"
    end
  end

  def install
    root = File.exist?("vuto") ? buildpath : Dir["*/vuto"].first&.then { |p| Pathname.new(p).dirname }
    odie "Could not locate vuto binary in archive" if root.nil?
    libexec.install Dir[root/"*"]
    chmod 0755, libexec/"vuto"
    bin.install_symlink libexec/"vuto"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vuto --version")
  end
end
