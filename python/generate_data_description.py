"""Build data_description.docx from data.sql using only the Python standard library."""

from pathlib import Path
import runpy

SCRIPT_DIR = Path(__file__).resolve().parent
ROOT = SCRIPT_DIR.parent

runpy.run_path(str(SCRIPT_DIR / "build_data_doc.py"), run_name="__main__")
runpy.run_path(str(SCRIPT_DIR / "html_to_docx.py"), run_name="__main__")
(ROOT / "data_description.html").unlink(missing_ok=True)
print(f"Generated {ROOT / 'data_description.docx'}")
