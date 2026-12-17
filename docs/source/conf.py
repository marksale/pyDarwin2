import os
import sys
from pathlib import Path

# Add the pyDarwin2 source directory to the Python path.
PROJECT_ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(PROJECT_ROOT / "src"))

# Project information
project = "pyDarwin2"
copyright = "2026, Mark Sale"
author = "Mark Sale"

release = "0.1.0"
version = release

# Sphinx extensions
extensions = [
    "sphinx.ext.autodoc",
    "sphinx.ext.autosummary",
    "sphinx.ext.napoleon",
    "sphinx.ext.viewcode",
    "sphinx.ext.intersphinx",
    "myst_parser",
]

# Generate API summaries automatically
autosummary_generate = True

# Include class and function docstrings
autodoc_default_options = {
    "members": True,
    "undoc-members": False,
    "show-inheritance": True,
}

# Support Google and NumPy-style Python docstrings
napoleon_google_docstring = True
napoleon_numpy_docstring = True

# Mock imports for dependencies that may not be available
# in the documentation build environment.
autodoc_mock_imports = [
    "rpy2",
]

# Source file formats
source_suffix = {
    ".rst": "restructuredtext",
    ".md": "markdown",
}

# Main documentation page
master_doc = "index"

# HTML theme
html_theme = "sphinx_rtd_theme"

html_title = "pyDarwin2 Documentation"

html_static_path = ["_static"]

exclude_patterns = [
    "_build",
    "Thumbs.db",
    ".DS_Store",
]