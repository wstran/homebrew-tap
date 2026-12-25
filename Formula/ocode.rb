class Ocode < Formula
  desc "Fast terminal code reader and editor that shows Markdown as a page"
  homepage "https://github.com/wstran/ocode"
  license "MIT"

  head do
    url "https://github.com/wstran/ocode.git", branch: "main"

    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/wstran/ocode/releases/download/v1.3.0/ocode-aarch64-apple-darwin.tar.gz"
      sha256 "ee210f5022a38e119104ccb5e92352531193854905054ab264e62f9ff2e534a8"
    end

    on_intel do
      url "https://github.com/wstran/ocode/releases/download/v1.3.0/ocode-x86_64-apple-darwin.tar.gz"
      sha256 "a7267c152e3fbb8f0b9514787476f4012c982066676ee5de82e468b34e093c82"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wstran/ocode/releases/download/v1.3.0/ocode-aarch64-unknown-linux-musl.tar.gz"
      sha256 "89ad6d71549e4cc7bb3b4738f5000273a6f98824c633a1483f5b5a7faf53ae61"
    end

    on_intel do
      url "https://github.com/wstran/ocode/releases/download/v1.3.0/ocode-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a8b64600469a41f6371f6864af9de042c6a5be357373c377c3fe8583ba78e009"
    end
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args
    else
      bin.install "ocode"
      doc.install "THIRD-PARTY-LICENSES.txt"
    end
  end

  def caveats
    <<~EOS
      Lean 4 files get errors, goals, completion and suggestions from Lean
      itself, which is installed on its own:
        brew install elan-init && elan default stable
      For mathematics with Mathlib, see:
        https://github.com/wstran/ocode#getting-lean-and-mathlib
    EOS
  end

  test do
    assert_match "ocode #{version}", shell_output("#{bin}/ocode --version")

    # Opening a missing path must fail loudly rather than start the UI.
    assert_match "does not exist", shell_output("#{bin}/ocode /nonexistent 2>&1", 1)
  end
end
