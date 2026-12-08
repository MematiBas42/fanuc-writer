"""fanuc-writer: turn typed text into a single-stroke robot path and a FANUC .LS program."""

from .export import (
    RobotPoint,
    build_robot_points,
    export_csv,
    export_fanuc_snippet,
    export_ls,
    export_svg,
    program_name,
    render_ls,
    validate_xyz,
)
from .font import GLYPHS, WIDTHS, supported_characters
from .layout import (
    Config,
    fit_text_to_paper,
    fits_paper,
    layout_text,
    robot_strokes,
    stroke_bounds,
)

__version__ = "0.1.0"

__all__ = [
    "Config",
    "GLYPHS",
    "RobotPoint",
    "WIDTHS",
    "build_robot_points",
    "export_csv",
    "export_fanuc_snippet",
    "export_ls",
    "export_svg",
    "fit_text_to_paper",
    "fits_paper",
    "layout_text",
    "program_name",
    "render_ls",
    "robot_strokes",
    "stroke_bounds",
    "supported_characters",
    "validate_xyz",
]
