from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]


def test_readme_is_present_and_descriptive():
    readme = ROOT / "README.md"
    assert readme.is_file()
    content = readme.read_text(encoding="utf-8-sig").strip()
    assert len(content) >= 500
    assert content.startswith("#")


def test_bilingual_context_and_retrospective_are_present():
    required = (
        "01-context/context_en.md",
        "01-context/context_fr.md",
        "06-retrospective/retrospective_en.md",
        "06-retrospective/retrospective_fr.md",
    )
    for relative_path in required:
        path = ROOT / relative_path
        assert path.is_file(), f"Missing required artifact: {relative_path}"
        assert path.read_text(encoding="utf-8-sig").strip(), f"Empty artifact: {relative_path}"


def test_no_accidental_empty_markdown_deliverables():
    empty = [
        str(path.relative_to(ROOT))
        for path in ROOT.rglob("*.md")
        if ".git" not in path.parts and not path.read_text(encoding="utf-8-sig").strip()
    ]
    assert not empty, f"Empty Markdown deliverables: {empty}"
