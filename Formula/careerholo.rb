class Careerholo < Formula
  desc "Open tech jobs in your terminal, from companies' own job boards"
  homepage "https://careerholo.com/terminal"
  url "https://raw.githubusercontent.com/amisini/homebrew-tap/main/careerholo/careerholo-1.0.2.tar.gz"
  sha256 "96a2fb582be1250b1197955bc3b2b8568e2b3f20bf25dc2998f410762df73866"
  version "1.0.2"

  def install
    inreplace "careerholo", "CAREERHOLO_INSTALLED_BY=script", "CAREERHOLO_INSTALLED_BY=brew"
    bin.install "careerholo"
    man1.install "careerholo.1"
    zsh_completion.install "_careerholo"
    bash_completion.install "careerholo.bash" => "careerholo"
  end

  test do
    assert_match "careerholo 1.0.2", shell_output("#{bin}/careerholo version")
  end
end
