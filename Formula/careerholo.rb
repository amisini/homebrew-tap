class Careerholo < Formula
  desc "Open tech jobs in your terminal, from companies' own job boards"
  homepage "https://careerholo.com/terminal"
  url "https://raw.githubusercontent.com/amisini/homebrew-tap/main/careerholo/careerholo-1.0.0.tar.gz"
  sha256 "aec06d63c92e52a35e17848eacecb3f9ec47c6d3d5ea43d8e743e5e37a096fc7"
  version "1.0.0"

  def install
    inreplace "careerholo", "CAREERHOLO_INSTALLED_BY=script", "CAREERHOLO_INSTALLED_BY=brew"
    bin.install "careerholo"
    man1.install "careerholo.1"
    zsh_completion.install "_careerholo"
    bash_completion.install "careerholo.bash" => "careerholo"
  end

  test do
    assert_match "careerholo 1.0.0", shell_output("#{bin}/careerholo version")
  end
end
