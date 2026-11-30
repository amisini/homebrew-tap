class Careerholo < Formula
  desc "Open tech jobs in your terminal, from companies' own job boards"
  homepage "https://careerholo.com/terminal"
  url "https://raw.githubusercontent.com/amisini/homebrew-tap/main/careerholo/careerholo-1.0.3.tar.gz"
  sha256 "9579f17f9f32f2089c299abe7c689e1158a5c2de336a0257c3d6a0c1da498dcf"
  version "1.0.3"

  def install
    inreplace "careerholo", "CAREERHOLO_INSTALLED_BY=script", "CAREERHOLO_INSTALLED_BY=brew"
    bin.install "careerholo"
    man1.install "careerholo.1"
    zsh_completion.install "_careerholo"
    bash_completion.install "careerholo.bash" => "careerholo"
  end

  test do
    assert_match "careerholo 1.0.3", shell_output("#{bin}/careerholo version")
  end
end
