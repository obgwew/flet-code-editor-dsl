from dataclasses import dataclass, field
from enum import Enum

import flet as ft

from .language import FoldRule


@dataclass
class HighlightRule:
    """Regex rule used by EditorRegex. The first rule that matches a character wins."""
    pattern: str
    color: str
    ignore_case: bool = False


@dataclass
class ErrorPattern:
    """Regex whose matches are underlined as errors (EditorRegex)."""
    pattern: str
    message: str = ""
    ignore_case: bool = False


@dataclass
class AutocompleteItem:
    """Display a short label while inserting a different replacement."""
    label: str
    insert_text: str


@dataclass
class ToolbarInput:
    """A configurable input rendered inside the editor toolbar."""
    key: str
    label: str = ""
    placeholder: str = ""
    initial_value: str = ""
    width: float = 120.0
    height: float | None = None
    color: str | None = None
    background_color: str | None = None
    expand: bool = False


class ErrorDisplayMode(str, Enum):
    UNDERLINE = "underline"
    LINE_BACKGROUND = "line_background"


class VerticalMode(str, Enum):
    FIXED = "fixed"
    BOUNDED = "bounded"
    UNLIMITED = "unlimited"


class ScrollMode(str, Enum):
    PAGE_FIRST = "page_first"
    EDITOR_FIRST = "editor_first"
    EDITOR_ONLY = "editor_only"


class ToolbarPosition(str, Enum):
    BOTTOM = "bottom"
    TOP = "top"


DEFAULT_SELECTION_MENU_ITEMS = ["cut", "copy", "paste", "select_all"]
DEFAULT_TOOLBAR_ITEMS = [
    "undo", "redo", "cut", "copy", "paste", "select_all", "select_mode",
    "left", "right", "up", "down", "home", "end", "tab",
]



@ft.control("EditorRegex")
class EditorRegex(ft.LayoutControl):
    """Regex-highlighted Flet code editor."""
    value: str = ""
    rules: list[HighlightRule] = field(default_factory=list)
    error_rules: list[ErrorPattern] = field(default_factory=list)
    error_color: str = "#F44747"
    wavy: bool = True
    error_display_mode: ErrorDisplayMode = ErrorDisplayMode.UNDERLINE
    error_background_color: str = "#55F44747"
    folds: list[FoldRule] = field(default_factory=list)
    fold_by_indent: bool = False

    line_numbers: bool = True
    syntax_highlighting: bool = True
    show_errors: bool = True
    code_folding: bool = True
    wrap: bool = False
    horizontal_scroll_padding: float = 0.0
    read_only: bool = False
    highlight_scope: str = "document"
    autocomplete: bool = True
    autocomplete_words: list[str | AutocompleteItem] = field(default_factory=list)
    remember_suggestions: bool = True
    autocomplete_trigger: str = ""
    auto_brackets: bool = False

    width_level: int | None = 17
    height_level: int | None = 17
    vertical_mode: VerticalMode = VerticalMode.FIXED
    min_lines: int | None = None
    max_lines: int | None = None

    font_family: str = "Consolas"
    font_size: float = 16.0
    default_color: str | None = None
    background_color: str | None = None
    debounce_ms: int = 150

    selection_menu: bool = True
    selection_menu_items: list[str] = field(default_factory=lambda: list(DEFAULT_SELECTION_MENU_ITEMS))
    mobile_controls: bool | None = None
    toolbar_items: list[str] = field(default_factory=lambda: list(DEFAULT_TOOLBAR_ITEMS))
    toolbar_position: ToolbarPosition = ToolbarPosition.BOTTOM
    toolbar_inputs: list[ToolbarInput] = field(default_factory=list)
    toolbar_button_size: float = 44.0
    toolbar_height: float = 44.0
    toolbar_background_color: str | None = None
    toolbar_foreground_color: str | None = None
    toolbar_autocomplete: bool = False
    toolbar_exit_button: bool = False
    toolbar_exit_position: str = "right"
    toolbar_arrow_position: str = "right"
    toolbar_arrow_items: list[str] = field(default_factory=lambda: ["up", "down"])
    cursor_pad: bool | None = None
    magnifier: bool | None = None
    magnifier_size: float = 110.0
    magnifier_zoom: float = 1.6
    scroll_mode: ScrollMode = ScrollMode.EDITOR_FIRST

    on_change: ft.ControlEventHandler["EditorRegex"] | None = None
    on_toolbar_input: ft.ControlEventHandler["EditorRegex"] | None = None


@ft.control("EditorTokens")
class EditorTokens(ft.LayoutControl):
    """Tokenizer-highlighted Flet code editor."""
    value: str = ""
    language: str = ""

    line_numbers: bool = True
    syntax_highlighting: bool = True
    show_errors: bool = True
    error_display_mode: ErrorDisplayMode = ErrorDisplayMode.UNDERLINE
    error_background_color: str = "#55F44747"
    code_folding: bool = True
    wrap: bool = False
    horizontal_scroll_padding: float = 0.0
    read_only: bool = False
    highlight_scope: str = "document"
    autocomplete: bool = True
    autocomplete_words: list[str | AutocompleteItem] = field(default_factory=list)
    remember_suggestions: bool = True
    autocomplete_trigger: str = ""
    auto_brackets: bool = False

    width_level: int | None = 17
    height_level: int | None = 17
    vertical_mode: VerticalMode = VerticalMode.FIXED
    min_lines: int | None = None
    max_lines: int | None = None

    font_family: str = "Consolas"
    font_size: float = 16.0
    default_color: str | None = None
    background_color: str | None = None
    debounce_ms: int = 150

    selection_menu: bool = True
    selection_menu_items: list[str] = field(default_factory=lambda: list(DEFAULT_SELECTION_MENU_ITEMS))
    mobile_controls: bool | None = None
    toolbar_items: list[str] = field(default_factory=lambda: list(DEFAULT_TOOLBAR_ITEMS))
    toolbar_position: ToolbarPosition = ToolbarPosition.BOTTOM
    toolbar_inputs: list[ToolbarInput] = field(default_factory=list)
    toolbar_button_size: float = 44.0
    toolbar_height: float = 44.0
    toolbar_background_color: str | None = None
    toolbar_foreground_color: str | None = None
    toolbar_autocomplete: bool = False
    toolbar_exit_button: bool = False
    toolbar_exit_position: str = "right"
    toolbar_arrow_position: str = "right"
    toolbar_arrow_items: list[str] = field(default_factory=lambda: ["up", "down"])
    cursor_pad: bool | None = None
    magnifier: bool | None = None
    magnifier_size: float = 110.0
    magnifier_zoom: float = 1.6
    scroll_mode: ScrollMode = ScrollMode.EDITOR_FIRST

    on_change: ft.ControlEventHandler["EditorTokens"] | None = None
    on_toolbar_input: ft.ControlEventHandler["EditorTokens"] | None = None
