class Careerholo < Formula
  desc "Open tech jobs in your terminal, from companies' own job boards"
  homepage "https://careerholo.com/terminal"
  url "https://raw.githubusercontent.com/amisini/homebrew-tap/main/careerholo/careerholo-1.0.1.tar.gz"
  sha256 "ac1d60375675ad80c476b63118761ea9e4ac0914c9509bcbda4622a1c5019861"
  version "1.0.1"

  def install
    inreplace "careerholo", "CAREERHOLO_INSTALLED_BY=script", "CAREERHOLO_INSTALLED_BY=brew"
    bin.install "careerholo"
    man1.install "careerholo.1"
    zsh_completion.install "_careerholo"
    bash_completion.install "careerholo.bash" => "careerholo"
  end

  test do
    assert_match "careerholo 1.0.1", shell_output("#{bin}/careerholo version")
  end
end
