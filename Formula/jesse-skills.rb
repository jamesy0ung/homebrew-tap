class JesseSkills < Formula
  desc "Install Jesse Merhi's skills and commands for AI coding agents"
  homepage "https://github.com/jesse-merhi/skills"
  url "https://github.com/jesse-merhi/skills/archive/17966aa10dea9af1c2092d43ac37501bb87a5a51.tar.gz"
  version "2026.12.11.233551"
  sha256 "4449198066035a64aaf6cc9a3a509d1facdafd509bf38bd1caee9ad5f73f0a8e"
  license "MIT"
  head "https://github.com/jesse-merhi/skills.git", branch: "main"

  livecheck do
    skip "Updated from main by the bump-jesse-skills workflow"
  end

  depends_on "bun" => :build
  depends_on "node"

  def install
    system "bun", "ci", "--production"
    libexec.install buildpath.children.reject { |path| path == buildpath/".brew_home" }

    (bin/"jesse-skills").write <<~EOS
      #!/bin/sh
      installer="#{var}/jesse-skills/install-skills"
      if [ ! -f "$installer" ]; then
        echo "Missing $installer. Run brew postinstall jesse-skills." >&2
        exit 1
      fi

      exec "#{formula_opt_bin("node")}/node" "$installer" "$@"
    EOS
  end

  post_install_steps do
    # Upstream records the real path, so even an opt symlink would change ownership on upgrade.
    remove "jesse-skills.new", base: :var, recursive: true
    copy ".", "jesse-skills.new", source_base: :libexec, target_base: :var, recursive: true
    if_path_exists "jesse-skills", base: :var do
      remove "jesse-skills.old", base: :var, recursive: true
      move "jesse-skills", "jesse-skills.old", source_base: :var, target_base: :var
    end
    move "jesse-skills.new", "jesse-skills", source_base: :var, target_base: :var
    remove "jesse-skills.old", base: :var, recursive: true
  end

  def caveats
    <<~EOS
      Run this after installation and again after each brew upgrade:
        jesse-skills --harness claude --model opus

      To migrate from an existing clone, use this once while the clone still exists:
        jesse-skills --harness claude --model opus --previous-source ~/repos/skills/skills
    EOS
  end

  test do
    args = "--harness claude --model opus --root #{testpath}/claude --bin-dir #{testpath}/bin"
    assert_match "skills for claude", shell_output("#{bin}/jesse-skills #{args}")
    assert_predicate testpath/"claude/skills/code-review", :symlink?
    assert_path_exists testpath/"claude/skills/code-review/SKILL.md"

    marker = testpath/"claude/.skill-variants/jesse-merhi-skills/.skill-variant-view.json"
    assert_equal (var/"jesse-skills/skills").realpath.to_s, JSON.parse(marker.read).fetch("sourceRoot")
  end
end
